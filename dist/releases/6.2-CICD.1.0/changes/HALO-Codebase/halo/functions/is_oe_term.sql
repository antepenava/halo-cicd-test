-- liquibase formatted sql
-- changeset HALO:1764246102967 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\is_oe_term.sql
-- sqlcl_snapshot src/database/halo/functions/is_oe_term.sql:null:b5ed89b10a05067f7a622a6d3dd1576cfa9959f3:create

create or replace function halo.is_oe_term (
    term           in varchar2,
    termtype       in varchar2,
    avoid_oe_check in number default 1
) return varchar2 is
    check_result     number := 0;
    oe_collection_id varchar2(100) := gom_get_common_profile_value('Event coding', 'OE term collection ID');
begin
    if avoid_oe_check = 1 then
        return 0;
    elsif
        term is not null
        and termtype = 'LLT'
    then
        select
            count(*)
        into check_result
        from
                 gom_process_master gm
            join meddra_x_collection x on x.collection_id = gm.master_id
                                          and x.collection_revision = gm.revision
                                          and x.meddra_llt_code = term
        where
                nvl(gm.master_deactivated, 0) = 0
            and gm.current_revision = 1;

    end if;

    if check_result > 0 then
        return 1;
    else
        return 0;
    end if;
end;
/

