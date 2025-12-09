-- liquibase formatted sql
-- changeset HALODB:1764329694034 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_smq_x_pt.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_smq_x_pt.sql:null:f4165243af5ef0ca9757f95e4e9f43fe071d823c:create

create table halodb.meddra_smq_x_pt (
    smq_id             number,
    pt_code            number,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    meddra_smq_x_pt_id number default ( halo.seq_meddra_smq_x_pt_pk.nextval ) not null enable
)
    parallel;

