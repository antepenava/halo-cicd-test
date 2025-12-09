-- liquibase formatted sql
-- changeset HALODB:1764329725134 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_link_korea_mpid_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_link_korea_mpid_load.sql:null:18afe6b7e40d381b4fa244c846a5f38c418c8696:create

create table halodb.whodd_c_link_korea_mpid_load (
    med_prod_id           varchar2(10 char),
    kr_std_prod_code      varchar2(9 char),
    marketing_auth_holder varchar2(80 char),
    pharm_form            varchar2(80 char),
    strength_text         varchar2(2000 char),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    short_version         varchar2(20 char)
)
    parallel;

