-- liquibase formatted sql
-- changeset HALODB:1764329106100 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_name.sql:null:88a7919ae95ec18390feb1640834745125594887:create

create index halodb.idx_gmdn_name on
    halodb.gmdn_term (
        gmdn_name
    );

