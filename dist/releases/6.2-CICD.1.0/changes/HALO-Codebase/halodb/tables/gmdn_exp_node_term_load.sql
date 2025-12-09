-- liquibase formatted sql
-- changeset HALODB:1764329642021 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_exp_node_term_load.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_exp_node_term_load.sql:null:ff72306168360b1fe6a61577c5a7f2ce9c8f883e:create

create table halodb.gmdn_exp_node_term_load (
    ct_code   varchar2(60 char),
    term_code number,
    entity_id number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

