-- liquibase formatted sql
-- changeset HALODB:1764329719263 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\tmp_json_import_prohalo.sql
-- sqlcl_snapshot src/database/halodb/tables/tmp_json_import_prohalo.sql:null:6ab8a251ab4ca53485259583aae3e450bf9bcfa4:create

create table halodb.tmp_json_import_prohalo (
    date_start date,
    json_data  clob,
    entity_id  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    )
);

