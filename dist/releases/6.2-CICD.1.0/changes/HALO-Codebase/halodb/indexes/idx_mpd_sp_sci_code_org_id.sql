-- liquibase formatted sql
-- changeset HALODB:1764329239098 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_sci_code_org_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_sci_code_org_id.sql:null:04931b51ac43d5e82f0d004e1a979ef2d0ad5ff8:create

create index halodb.idx_mpd_sp_sci_code_org_id on
    halodb.mpd_sp (
        owner_org_id,
        scientific_code
    );

