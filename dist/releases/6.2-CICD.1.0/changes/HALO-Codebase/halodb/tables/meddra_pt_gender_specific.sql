-- liquibase formatted sql
-- changeset HALODB:1764329690206 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_pt_gender_specific.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_pt_gender_specific.sql:null:72e3cce852283f6c486419f0a909c7d447b75de8:create

create table halodb.meddra_pt_gender_specific (
    pt_code                      number(8, 0) not null enable,
    pt_name                      varchar2(1500 char),
    gender_specific_flag         number,
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date           timestamp(6) default current_timestamp not null enable,
    comment_pt_gender_specific   varchar2(1500 char),
    meddra_pt_gender_specific_id number default ( halo.seq_meddra_pt_gender_specific_pk.nextval ) not null enable
)
    parallel;

