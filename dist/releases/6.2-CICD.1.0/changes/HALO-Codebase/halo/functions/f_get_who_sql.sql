-- liquibase formatted sql
-- changeset HALO:1764243445463 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\f_get_who_sql.sql
-- sqlcl_snapshot src/database/halo/functions/f_get_who_sql.sql:null:b83490edb9133b6bb392eef017a1db39ac8369c2:create

create or replace function halo.f_get_who_sql (
    in_mpid      in varchar2 default null,
    in_drugname  in varchar2 default null,
    in_atccode   in varchar2 default null,
    in_version   in varchar2 default 1,
    in_drug_code varchar2 default null,
    in_krcode    varchar2 default null
) return varchar2 as
    v_sql varchar2(2000);
begin
    if ( in_version = 1
    or in_version is null ) then
        v_sql := 'select distinct "MPID", "Drug Code", "Drug Name", "Name Specifier", "Ingredient(s)", "ATC code and text", "Country", MAH, "Pharm. form", "Pharm. strength", "Generic", "Preferred", "KRCODE", "Korea - Form", "Korea - Strength" '
                 || ' from MAT_VIEW_WHODRUG_GROUPED '
                 || ' WHERE 1 = 1'; -- This simplifies the addition of possible additional queries
        if ( in_mpid is not null ) then
            v_sql := v_sql
                     || ' and "MPID" like '''
                     || in_mpid
                     || '%''';
        end if;

        if ( in_drugname is not null ) then
            v_sql := v_sql
                     || ' and lower("Drug Name") like lower('''
                     || in_drugname
                     || '%'')';
        end if;

        if ( in_atccode is not null ) then
            v_sql := v_sql
                     || ' and lower("ATC code and text") like lower('''
                     || in_atccode
                     || '%'')';
        end if;

        if ( in_drug_code is not null ) then
            v_sql := v_sql
                     || ' and lower("Drug Code") like lower('''
                     || in_drug_code
                     || '%'')';
        end if;

        if ( in_krcode is not null ) then
            v_sql := v_sql
                     || ' and lower("KRCODE") like lower('''
                     || in_krcode
                     || '%'')';
        end if;

    end if;
/* B3 dictionary - not currently used */
/* else v_sql := 'select distinct null as "MPID", dd.drug_record_number || dd.SEQ_NUM1 || dd.SEQ_NUM2 AS "Drug Code", dd.Drug_name as "Drug Name", null as "Name Specifier", listagg( bna.substance_name, '', '') as "Ingredient(s)", listagg(  ina.atc_code || '', '' || ina.atc_text, '','') as "ATC code & ATC text", null as "Country", null as "MAH", null AS "Pharm. form", null as "Pharm. strength", DECODE(DD.Designation,''N'',''Y'',''X'',''Y'',''N'') as "GENERIC", CASE WHEN dd.drug_record_number LIKE ''9%'' THEN ''Y'' ELSE Decode(substr(dd.SEQ_NUM2,-3),null,null,''001'',Decode(DD.Designation,''N'',''Y'',''X'',''Y'',''N''),''N'') END as "Preferred" from WHODD_B_DRUG_DICT dd, WHODD_B_INGREDIENTS ing, WHODD_B_SUBSTANCES bna, WHODD_B_ATC_CLASSIFICATION dda, WHODD_B_ATC_TEXT ina WHERE ing.drug_record_number(+)=dd.drug_record_number and ing.seq_num1(+)=dd.seq_num1 and bna.CAS_NUMBER(+)=ing.CAS_NUMBER and dda.drug_record_number(+)=dd.drug_record_number and dda.seq_num1(+)=dd.seq_num1 and ina.atc_code(+)=dda.atc_code';
        if(IN_DRUGNAME is not null) then v_sql := v_sql || ' and lower(dd.Drug_name) like lower(''' || IN_DRUGNAME || '%'')';
        end if;
        if(IN_ATCCODE is not null) then v_sql := v_sql || ' and lower(ina.atc_code) like lower(''' || IN_ATCCODE || '%'')';
        end if;
        if(IN_DRUG_CODE is not null) then v_sql := v_sql || ' and lower(dd.drug_record_number || dd.SEQ_NUM1 || dd.SEQ_NUM2) like lower(''' || IN_DRUG_CODE || '%'')';
        end if;
        v_sql := v_sql || ' group by dd.drug_record_number || dd.SEQ_NUM1 || dd.sEQ_NUM2, DD.Drug_name, DD.Designation, substr(dd.SEQ_NUM2,-3), dd.drug_record_number';
*/
    return v_sql;
end;
/

