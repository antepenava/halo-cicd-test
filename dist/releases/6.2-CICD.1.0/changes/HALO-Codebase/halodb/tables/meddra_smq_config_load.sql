-- liquibase formatted sql
-- changeset HALODB:1764329693231 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_smq_config_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_smq_config_load.sql:null:09dcc45af0235b71d618255e9b0d9df68f43a9a7:create

create table halodb.meddra_smq_config_load (
    id                 number,
    smq_name           varchar2(4000 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code      varchar2(2 char),
    last_modified_date timestamp(6) default current_timestamp not null enable
)
    parallel;

alter table halodb.meddra_smq_config_load
    add constraint meddra_smq_config_load_id_nn check ( id is not null ) enable;

