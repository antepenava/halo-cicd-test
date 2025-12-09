-- liquibase formatted sql
-- changeset HALO:1764246103596 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\validation_conditional_mandatory.sql
-- sqlcl_snapshot src/database/halo/functions/validation_conditional_mandatory.sql:null:0f96f8195f393294992e7bc80d105d6a728083d5:create

create or replace function halo.validation_conditional_mandatory (
    v_master_id in number,
    v_table     in varchar2,
    v_condition in varchar2 default null
) return number is
    v_sql varchar2(2000);
    v_res varchar(30);
    v_ret number(1, 0);
begin
    v_ret := 1;
	--v_sql := 'select ''Missing'' VAL from dual where exists (select 1 from '|| v_table ||' c where c.master_id = '|| v_master_id ||' and c.revision = GOM_CURRENT_PREC_REVISION(c.'|| v_master_id ||')) ';
    if v_condition is not null then
        v_sql := 'select ''Missing (Mandatory)'' VAL from dual where  exists (select 1 from '
                 || v_table
                 || ' c where c.master_id = '
                 || v_master_id
                 || ' and c.revision = GOM_CURRENT_PREC_REVISION(c.master_id)  and ('
                 || v_condition
                 || '))';

    else
        v_sql := 'select ''Missing (Mandatory)'' VAL from dual where  exists (select 1 from '
                 || v_table
                 || ' c where c.master_id = '
                 || v_master_id
                 || ' and c.revision = GOM_CURRENT_PREC_REVISION(c.master_id))';
    end if;

    begin
        execute immediate v_sql
        into v_res;
    exception
        when no_data_found then
            v_ret := 0;
    end;
    return v_ret;
--EXCEPTION
--WHEN OTHERS THEN
  -- raise_application_error(-20001,'error - '||SQLCODE||' -ERROR- '||SQLERRM);
end;
/

