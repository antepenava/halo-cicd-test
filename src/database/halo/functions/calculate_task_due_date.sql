create or replace function halo.calculate_task_due_date (
    task_escalatedays in number
) return date is 
------------------------------------------------ 
-- Purpose:            Return a date as current_date + a specified number of days  
-- Input/Output:       task_escalatedays: Number representing the days to add 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------ 
begin
    return current_date + task_escalatedays;
end;
/


-- sqlcl_snapshot {"hash":"ccb762a8483b9e35e2572b7c04d8c04557577131","type":"FUNCTION","name":"CALCULATE_TASK_DUE_DATE","schemaName":"HALO","sxml":""}