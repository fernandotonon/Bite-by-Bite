// Bite by Bite - MIT License, see LICENSE
#pragma once

#include <QObject>
#include <QSize>
#include <QString>
#include <QtQml/qqmlregistration.h>

#include <QQuickItem>
class ManualAnimationDriver;

/// Offline frame clock for the store-page capture (--steam-capture). It replaces Qt's animation
/// driver, so every QML animation, Timer and FrameAnimation (the game clock, the rig clips, the
/// turntable) advances by exactly 1/fps per captured frame however long rendering and saving the
/// frame takes. The result is an evenly timed 60 fps take of the real game, never sped up or
/// interpolated. Not used by the game itself.
class FrameCapture : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(int frame READ frame NOTIFY frameChanged)
    Q_PROPERTY(bool running READ running NOTIFY runningChanged)
public:
    explicit FrameCapture(QObject *parent = nullptr);
    ~FrameCapture() override;

    int frame() const { return m_frame; }
    bool running() const { return m_running; }

    /// Writes frames as <dir>/<prefix>NNNNN.jpg from `item`'s window, scaled to `size` if needed.
    Q_INVOKABLE bool start(QQuickItem *item, const QString &dir, int fps, int maxFrames, QSize size);
    Q_INVOKABLE void stop();
    /// stop the clock for `ms` of wall time (models and textures finish loading) without grabbing frames
    Q_INVOKABLE void hold(int ms);

signals:
    void frameChanged();
    void runningChanged();
    /// emitted after the clock moved on and before the frame is grabbed: scripted steps go here
    void advanced(int frame, double seconds);
    void finished(int frames);
    void failed(const QString &reason);

private:
    void next();

    ManualAnimationDriver *m_driver = nullptr;
    QQuickItem *m_item = nullptr;
    QString m_dir;
    QSize m_size;
    int m_fps = 60;
    int m_max = 0;
    int m_frame = 0;
    bool m_running = false;
    qint64 m_holdUntil = 0;
};
