-- liquibase formatted sql
-- changeset HALODB:1764329238717 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_name_variation_type_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_name_variation_type_fk.sql:null:a84feb00e27ee17b40d1dcc45c77282841b3816e:create

create index halodb.idx_mpd_sp_name_variation_type_fk on
    halodb.mpd_sp (
        name_variation_type_id
    );

