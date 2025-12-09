-- liquibase formatted sql
-- changeset HALODB:1764329178947 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hierarchy_pt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hierarchy_pt_name_u.sql:null:9c5c0431ee84cb667a96ebfe250b253164d46d18:create

create index halodb.idx_meddra_hierarchy_pt_name_u on
    halodb.meddra_hierarchy ( upper(pt_name) );

