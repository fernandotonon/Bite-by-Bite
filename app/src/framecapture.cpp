// Bite by Bite - MIT License, see LICENSE
#include "framecapture.h"

#include <QAnimationDriver>
#include <QDateTime>
#include <QDir>
#include <QImage>
#include <QQuickItem>
#include <QQuickWindow>
#include <QTimer>

/// Animation time that only moves when the capture says so.
class ManualAnimationDriver : public QAnimationDriver
{
public:
    explicit ManualAnimationDriver(QObject *parent) : QAnimationDriver(parent) {}
    void step(qint64 ms) { m_elapsed = ms; advance(); }
    qint64 elapsed() const override { return m_elapsed; }
private:
    qint64 m_elapsed = 0;
};

FrameCapture::FrameCapture(QObject *parent) : QObject(parent) {}

FrameCapture::~FrameCapture()
{
    if (m_driver) m_driver->uninstall();
}

bool FrameCapture::start(QQuickItem *item, const QString &dir, int fps, int maxFrames, QSize size)
{
    if (m_running || !item || !item->window() || fps <= 0) return false;
    if (!QDir().mkpath(dir)) { emit failed(QStringLiteral("cannot create ") + dir); return false; }
    m_item = item; m_dir = dir; m_fps = fps; m_max = maxFrames; m_size = size; m_frame = 0;
    if (!m_driver) m_driver = new ManualAnimationDriver(this);
    m_driver->install();
    m_running = true;
    emit runningChanged();
    QTimer::singleShot(0, this, &FrameCapture::next);
    return true;
}

void FrameCapture::stop()
{
    if (!m_running) return;
    m_running = false;
    if (m_driver) m_driver->uninstall();
    emit runningChanged();
    emit finished(m_frame);
}

void FrameCapture::hold(int ms)
{
    m_holdUntil = QDateTime::currentMSecsSinceEpoch() + ms;
}

void FrameCapture::next()
{
    if (!m_running) return;
    if (QDateTime::currentMSecsSinceEpoch() < m_holdUntil) {
        if (m_item->window()) m_item->window()->update();     // keep the scene graph uploading meanwhile
        QTimer::singleShot(30, this, &FrameCapture::next);
        return;
    }
    if (m_max > 0 && m_frame >= m_max) { stop(); return; }
    // milliseconds are whole numbers: frame n is at round(n * 1000 / fps), so the clock never drifts
    m_driver->step(qRound64((m_frame + 1) * 1000.0 / m_fps));
    emit advanced(m_frame, (m_frame + 1) / double(m_fps));
    if (!m_running) return;
    QImage img = m_item->window()->grabWindow();
    if (img.isNull()) { emit failed(QStringLiteral("grabWindow returned nothing")); stop(); return; }
    if (m_size.isValid() && img.size() != m_size)
        img = img.scaled(m_size, Qt::IgnoreAspectRatio, Qt::SmoothTransformation);
    const QString file = QDir(m_dir).filePath(QStringLiteral("frame-%1.jpg").arg(m_frame, 5, 10, QLatin1Char('0')));
    if (!img.convertToFormat(QImage::Format_RGB888).save(file, "JPG", 95)) { emit failed(QStringLiteral("cannot write ") + file); stop(); return; }
    m_frame++;
    emit frameChanged();
    QTimer::singleShot(0, this, &FrameCapture::next);
}
