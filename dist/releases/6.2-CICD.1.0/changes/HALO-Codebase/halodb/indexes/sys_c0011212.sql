-- liquibase formatted sql
-- changeset HALODB:1764329287993 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\sys_c0011212.sql
-- sqlcl_snapshot src/database/halodb/indexes/sys_c0011212.sql:null:1b3edb02f900cb8fa6ef8fbc9f96a84056485f7c:create

create unique index halodb.sys_c0011212 on
    halodb.gom_e2br3_e_mig_gtt (
        event_id,
        entity_id
    );

