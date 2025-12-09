-- liquibase formatted sql
-- changeset HALODB:1764329236744 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_halo_code_pharm_form.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_halo_code_pharm_form.sql:null:b81b8ada7a8f0026131a961fcdaddac4eb0aab36:create

create index halodb.idx_mpd_sp_halo_code_pharm_form on
    halodb.mpd_sp (
        halo_code_pharm_form
    );

