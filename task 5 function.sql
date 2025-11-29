--Example 1
CREATE OR REPLACE FUNCTION bmi_category(check_bmi NUMERIC)
RETURNS TEXT AS $$
BEGIN
    IF check_bmi < 18.5 THEN
        RETURN 'Underweight';
    ELSIF check_bmi >= 18.5 AND check_bmi <= 24.9 THEN
        RETURN 'Normal Weight';
    ELSIF check_bmi >= 25.0 AND check_bmi <= 29.9 THEN
        RETURN 'Overweight';
    ELSE -- check_bmi >= 30.0
        RETURN 'Obese';
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Test case 1: Underweight (BMI = 17.2)
SELECT bmi_category(17.2) AS bmi_test_underweight;

-- Test case 2: Normal Weight (BMI = 22.5)
SELECT bmi_category(22.5) AS bmi_test_normal;

-- Test case 3: Obese (BMI = 35.8)
SELECT bmi_category(35.8) AS bmi_test_obese;


--Example 2
CREATE OR REPLACE FUNCTION get_priority_level(condition_description TEXT)
RETURNS TEXT AS $$
BEGIN
    -- Use ILIKE for case-insensitive matching
    IF condition_description ILIKE '%emergency%' OR condition_description ILIKE '%critical%' THEN
        RETURN 'Priority 1 - Immediate Admission';
    ELSIF condition_description ILIKE '%urgent%' OR condition_description ILIKE '%severe%' THEN
        RETURN 'Priority 2 - Admitted Within 24 Hours';
    ELSE -- Covers routine, minor, and scheduled cases
        RETURN 'Priority 3 - Scheduled Admission';
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Test case 1: Emergency condition
SELECT get_priority_level('Patient requires emergency surgery') AS test_emergency;

-- Test case 2: Urgent condition
SELECT get_priority_level('Urgent care needed for fractured arm') AS test_urgent;

-- Test case 3: Routine condition
SELECT get_priority_level('Routine checkup scheduled next week') AS test_routine;

-- Test case 4: Case-insensitive check
SELECT get_priority_level('CRITICAL head injury') AS test_critical;