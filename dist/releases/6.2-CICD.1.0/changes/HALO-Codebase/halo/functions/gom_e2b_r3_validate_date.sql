-- liquibase formatted sql
-- changeset HALO:1764324117535 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_e2b_r3_validate_date.sql
-- sqlcl_snapshot src/database/halo/functions/gom_e2b_r3_validate_date.sql:null:a5c67b07ce46cbf4dc4c775f862a52efe49be520:create

create or replace function halo.gom_e2b_r3_validate_date (
    p_date_string in varchar2,
    p_format      in varchar2,
    p_allow_msk   in boolean default false,
    p_allow_nask  in boolean default false,
    p_allow_asku  in boolean default false,
    p_allow_unk   in boolean default false
) return varchar2 as 
------------------------------------------------ 
-- Purpose:            Validates a text string against a date format (used for R3 validation) 
-- Input/Output:       p_allow_msk: true if null value MSK is allowed, p_date_string: string to validated, p_format: allowed format (date: YYYYMMDD, partial: YYYYMMDD, YYYYMM, YYYY, datetime: YYYYMMDD HH:MI, partialdatetime: YYYYMMDD, YYMM, YYYY, YYYYMMDD HH:MI, YYYYMMDD HH 
-- Changes:            1.0, 26-03-2020 Created (PSP) HALO 2.2 R3 capabilities 
------------------------------------------------ 
    l_datecheck  date;
    l_nf_allowed varchar2(100);
begin
    if p_allow_asku
    or p_allow_msk
    or p_allow_nask
    or p_allow_unk then
        l_nf_allowed := ' or null flavour (see help text for list of allowed values)';
    end if;
    if
        p_date_string is not null
        and p_format is not null
    then 
  
      -- Null flavour 
        if
            p_allow_msk
            and p_date_string = 'MSK'
        then
            return null;
        end if;
        if
            p_allow_nask
            and p_date_string = 'NASK'
        then
            return null;
        end if;
        if
            p_allow_asku
            and p_date_string = 'ASKU'
        then
            return null;
        end if;
        if
            p_allow_unk
            and p_date_string = 'UNK'
        then
            return null;
        end if;
        if p_format = 'date' then
            l_datecheck := to_date ( p_date_string, 'YYYYMMDD' );
        elsif p_format = 'partial' then
            if length(p_date_string) = length('YYYYMMDD') then
                l_datecheck := to_date ( p_date_string, 'YYYYMMDD' );
            elsif length(p_date_string) = length('YYYYMM') then
                l_datecheck := to_date ( p_date_string, 'YYYYMM' );
            elsif length(p_date_string) = length('YYYY') then
                l_datecheck := to_date ( p_date_string, 'YYYY' );
            else
                return 'Please use a valid date format ('
                       || p_format
                       || ')'
                       || l_nf_allowed;
            end if;
        elsif p_format = 'datetime' then
            l_datecheck := to_date ( p_date_string, 'YYYYMMDDHHMI' );
        elsif p_format = 'partialdatetime' then
            if length(p_date_string) = length('YYYYMMDD') then
                l_datecheck := to_date ( p_date_string, 'YYYYMMDD' );
            elsif length(p_date_string) = length('YYYYMM') then
                l_datecheck := to_date ( p_date_string, 'YYYYMM' );
            elsif length(p_date_string) = length('YYYY') then
                l_datecheck := to_date ( p_date_string, 'YYYY' );
            elsif length(p_date_string) = length('YYYYMMDDHHMI') then
                l_datecheck := to_date ( p_date_string, 'YYYYMMDDHHMI' );
            elsif length(p_date_string) = length('YYYYMMDDHH') then
                l_datecheck := to_date ( p_date_string, 'YYYYMMDDHH' );
            else
                return 'Please use a valid date format ('
                       || p_format
                       || ')'
                       || l_nf_allowed;
            end if;
        else
            return 'Please use a valid date format ('
                   || p_format
                   || ')'
                   || l_nf_allowed;
        end if;

    end if;

    return null;
exception
    when others then
        return 'Please use a valid date format ('
               || p_format
               || ')'
               || l_nf_allowed;
end;
/

