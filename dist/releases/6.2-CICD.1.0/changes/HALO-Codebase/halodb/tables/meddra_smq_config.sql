-- liquibase formatted sql
-- changeset HALODB:1764329693070 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_smq_config.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_smq_config.sql:null:d9d125bfdbaacf8ac04d002dba025a9586377e1a:create

create table halodb.meddra_smq_config (
    meddra_smq_config_id number default halo.seq_meddra_smq_config_pk.nextval not null enable,
    smq_name             varchar2(1500 char),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_smq_config   varchar2(1500 char)
)
    parallel;

alter table halodb.meddra_smq_config
    add constraint meddra_smq_config_id_nn check ( meddra_smq_config_id is not null ) enable;

