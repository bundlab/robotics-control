#include <iostream>
#include "../include/robot_controller.h"

void move_forward()
{
    std::cout << "[ROBOT] Moving Forward" << std::endl;
}

void move_backward()
{
    std::cout << "[ROBOT] Moving Backward" << std::endl;
}

void turn_left()
{
    std::cout << "[ROBOT] Turning Left" << std::endl;
}

void turn_right()
{
    std::cout << "[ROBOT] Turning Right" << std::endl;
}

void stop_robot()
{
    std::cout << "[ROBOT] Stopped" << std::endl;
}

float get_temperature()
{
    return 28.5f;
}

float get_distance()
{
    return 125.8f;
}

float get_battery()
{
    return 87.3f;
}
