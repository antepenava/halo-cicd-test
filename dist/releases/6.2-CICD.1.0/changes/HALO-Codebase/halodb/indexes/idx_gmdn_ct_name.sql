-- liquibase formatted sql
-- changeset HALODB:1764329105573 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_name.sql:null:53ff0306b6aa247ddd024988741fd35c8768ad73:create

create index halodb.idx_gmdn_ct_name on
    halodb.gmdn_ct (
        gmdn_ct_name
    );

