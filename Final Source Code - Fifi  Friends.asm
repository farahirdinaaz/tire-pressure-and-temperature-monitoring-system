# CSCI 3301 SECTION 2, GROUP FIFI & FRIENDS 
# TITLE: TIRE PRESSURE AND TEMPERATURE MONITORING SYSTEM
# FINAL SOURCE CODE

# GROUP MEMBERS: 
# 1. FITRAH NUR HUMAIRA BINTI MUHAMAD RADAUDIN 2212822
# 2. FARAH IRDINA BINTI AHMAD ZULKIFLEE 2215184
# 3. FATIN NABLIA BINTI ABDUL KARIM 2213028
# 4. NUR NAYLIE KHAIRINA BINTI ABU HASHIM 2215376

# This program monitors tyre pressure and temperature through 3 situations:
# 1. Tire Pressure (PSI): Alerts if the pressure is out of the safe range (30-35 PSI).
# 2. Car Load (kg): Alerts if the load exceeds the maximum safe limit (630 kg).
# 3. Car Speed (km/h): Alerts if the speed exceeds the safe limit (200 km/h).

# Instructions:
# 1. The system continuously cycles through three modules:
#    - Tire Pressure: Enter an integer between 30-35 for a safe message. Other values trigger an alert.
#    - Car Load: Enter a value below or equal to 630 for a safe message. Higher values trigger an overload warning.
#    - Car Speed: Enter a positive integer below or equal to 200 for a safe message. Higher values trigger an alert. Negative values trigger an invalid input warning.
# 2. The sensor will keep on checking on one module, until it is within the safe range before it continue to the next module
# 3. To stop the program, terminate the execution.

	.data
# Tyre Pressure 
pressure_input:	.asciiz "\nEnter tire pressure (PSI): "
pressure_alert:	.asciiz "Beep Beep (alarm sound). The tire pressure is out of range!\n"
pressure_safe:	.asciiz "The tire pressure is fine.\n"
min_pressure:	.word 30
max_pressure:	.word 35

# Car Load 
load_input:   	.asciiz "Enter car load (in kg): "
load_alert:  	.asciiz "Light Warning ON: Overload detected! Tire pressure at risk.\n"
load_safe:     	.asciiz "Light Warning OFF: Load is within safe limits.\n"
load_check:   	.asciiz "Checking load sensor...\n"
max_load:      	.word 630

# Car Speed
speed_input:   	.asciiz "Enter the car speed (in km/h): "
speed_invalid: 	.asciiz "Invalid input. Please enter a positive value.\n"
speed_alert: 	.asciiz "Car speed exceeds the limit! Slow down.\n"
speed_safe:    	.asciiz "Car speed is within the safe range.\n"
speed_check:	.asciiz "Checking speed sensor...\n"
max_speed:     	.word 200

	.text
main:
    # Start of the integrated system
    jal tyre_pressure_module  # Check tire pressure
    jal car_load_module       # Check car load
    jal car_speed_module      # Check car speed
    j main                    # Restart the monitoring system

# Tyre Pressure Module
tyre_pressure_module:
pressure_loop:
    # Prompt user for tire pressure
    li $v0, 4
    la $a0, pressure_input
    syscall

    # Read user input
    li $v0, 5
    syscall
    move $t0, $v0

    # Load minimum and maximum range
    lw $t1, min_pressure
    lw $t2, max_pressure

    # Check if pressure is out of range
    blt $t0, $t1, pressure_alert_msg		
    bgt $t0, $t2, pressure_alert_msg

    # If safe, proceed to next module
    li $v0, 4
    la $a0, pressure_safe
    syscall
    jr $ra

pressure_alert_msg:
    # Display alert sound and retry
    li $v0, 4
    la $a0, pressure_alert
    syscall
    j pressure_loop  # Retry the pressure module

# Car Load Module
car_load_module:
load_loop:
    # Display sensor check message
    li $v0, 4
    la $a0, load_check
    syscall

    # Prompt user for car load
    li $v0, 4
    la $a0, load_input
    syscall

    # Read user input
    li $v0, 5
    syscall
    move $t0, $v0

    # Load maximum load
    lw $t1, max_load

    # Compare user load with maximum load
    ble $t0, $t1, load_safe_msg

    # If overload, display alert and retry
    li $v0, 4
    la $a0, load_alert
    syscall
    j load_loop

load_safe_msg:
    # If safe, proceed to next module
    li $v0, 4
    la $a0, load_safe
    syscall
    jr $ra

# Car Speed Module
car_speed_module:
speed_loop:
    # Display sensor check message
    li $v0, 4
    la $a0, speed_check
    syscall

    # Prompt user for car speed
    li $v0, 4
    la $a0, speed_input
    syscall

    # Read user input
    li $v0, 5
    syscall
    move $t0, $v0

    # Check if input is negative
    bltz $t0, speed_invalid_msg

    # Load maximum speed
    lw $t1, max_speed

    # Compare user speed with maximum speed
    ble $t0, $t1, speed_safe_msg

    # If speed exceeds limit, display alert and retry
    li $v0, 4
    la $a0, speed_alert
    syscall
    j speed_loop

speed_safe_msg:
    # If safe, proceed to next module
    li $v0, 4
    la $a0, speed_safe
    syscall
    jr $ra

speed_invalid_msg:
    # Display invalid input message and retry
    li $v0, 4
    la $a0, speed_invalid
    syscall
    j speed_loop
