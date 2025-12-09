-- liquibase formatted sql
-- changeset HALO:1764246494280 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_insert_gom_agreement_x_org.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_insert_gom_agreement_x_org.sql:null:38b8d1d1b949990b5adb7bf8b8b5b92a07d18e1d:create

create or replace procedure halo.gom_insert_gom_agreement_x_org /******************************************************************************************************************
File Name     : GOM_INSERT_GOM_AGREEMENT_X_ORG
Purpose       : To link Agreement and organisation link IN GOM_AGREEMENT_X_ORG
Input         : master id
Change Log    : Sudarshan Hegde, 21-JUL-2022 Created
******************************************************************************************************************/ (
    p_agr_master_id integer,
    p_agr_revision  integer,
    p_orgentity_id  integer,
    p_relation      varchar2
) as
    v_link_id number := 0;
    l_status  varchar2(4000);
begin
    begin
        insert into gom_agreement_x_org (
            axo_id,
            agreement_master_id,
            agreement_revision,
            orgentity_id,
            relation
        ) values ( gom_agreement_x_org_seq.nextval,
                   p_agr_master_id,
                   p_agr_revision,
                   p_orgentity_id,
                   p_relation );

    exception
        when others then
            l_status := 'master ID: '
                        || p_agr_master_id
                        || '. '
                        || sqlerrm
                        || chr(13)
                        || chr(10)
                        || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_INSERT_GOM_AGREEMENT_X_ORG', 4,
                                     l_status);
            raise;
    end;
end gom_insert_gom_agreement_x_org;
/

