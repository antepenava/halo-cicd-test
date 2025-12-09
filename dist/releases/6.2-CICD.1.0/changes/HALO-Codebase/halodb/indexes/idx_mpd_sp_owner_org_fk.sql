-- liquibase formatted sql
-- changeset HALODB:1764329238783 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_owner_org_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_owner_org_fk.sql:null:d56925b04d0a9179a65f96e8053b18bcc9e957bc:create

create index halodb.idx_mpd_sp_owner_org_fk on
    halodb.mpd_sp (
        owner_org_id
    );

