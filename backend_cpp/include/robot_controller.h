#ifndef ROBOT_CONTROLLER_H
#define ROBOT_CONTROLLER_H

#ifdef __cplusplus
extern "C" {
#endif

void move_forward();
void move_backward();
void turn_left();
void turn_right();
void stop_robot();

float get_temperature();
float get_distance();
float get_battery();

#ifdef __cplusplus
}
#endif

#endif
