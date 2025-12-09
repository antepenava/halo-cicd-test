-- liquibase formatted sql
-- changeset HALODB:1764329641956 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_exp_node_load.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_exp_node_load.sql:null:1d491883f75e34107e068e1b6afe5ad9fe7d72bf:create

create table halodb.gmdn_exp_node_load (
    gmdn_id         number not null enable,
    gmdn_path       varchar2(200 char),
    gmdn_code       varchar2(60 char),
    gmdn_name       varchar2(200 char),
    gmdn_definition varchar2(2000 char),
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

