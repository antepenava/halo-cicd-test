create or replace function halodb.gom_convert_dates (
    p_inputstring in varchar2
) return timestamp with time zone
    deterministic
is 
------------------------------------------------ 
-- Purpose:            Converts R3 timestamps to timestamp format
-- Changes             17-12-2024 vk Created                      
------------------------------------------------ 
    l_date varchar2(100);
begin
    select
        case
            when validate_conversion(p_inputstring as
                date, 'YYYY') = 1             then
                to_timestamp_tz(p_inputstring, 'YYYY')
            when validate_conversion(p_inputstring as
                date, 'YYYYMM') = 1           then
                to_timestamp_tz(p_inputstring, 'YYYYMM')
            when validate_conversion(p_inputstring as
                date, 'YYYYMMDD') = 1         then
                to_timestamp_tz(p_inputstring, 'YYYYMMDD')
            when validate_conversion(p_inputstring as
                date, 'YYYYMMDDHH24') = 1     then
                to_timestamp_tz(p_inputstring, 'YYYYMMDDHH24')
            when validate_conversion(p_inputstring as
                date, 'YYYYMMDDHH24MI') = 1   then
                to_timestamp_tz(p_inputstring, 'YYYYMMDDHH24MI')
            when validate_conversion(p_inputstring as
                date, 'YYYYMMDDHH24MISS') = 1 then
                to_timestamp_tz(p_inputstring, 'YYYYMMDDHH24MISS')
            else
                null
        end
    into l_date
    from
        dual;

    return l_date;
end;
/


-- sqlcl_snapshot {"hash":"1d0e6ad93611d81f5e2da41ab636f12986931bb7","type":"FUNCTION","name":"GOM_CONVERT_DATES","schemaName":"HALODB","sxml":""}