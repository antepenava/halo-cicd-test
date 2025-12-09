-- liquibase formatted sql
-- changeset HALODB:1764329091401 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mir_admin_info.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mir_admin_info.sql:null:2dd756c30d449a845a2010ba77e6653acdaf30af:create

create unique index halodb.ak_mir_admin_info on
    halodb.mir_admin_info (
        master_id,
        revision,
        entity_id
    );

