-- liquibase formatted sql
-- changeset HALODB:1764329239042 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_product_type_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_product_type_fk.sql:null:b43f79a53edb8b62c2843b20218c43b3a6ca820a:create

create index halodb.idx_mpd_sp_product_type_fk on
    halodb.mpd_sp (
        product_type_id
    );

