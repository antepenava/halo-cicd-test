-- liquibase formatted sql
-- changeset HALO:1764328980880 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_whodd_clusters.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_whodd_clusters.sql:null:7b070b2e382e090f64ebbb53e32c0ef123e21203:create

create or replace editionable synonym halo.gom_whodd_clusters for halodb.vw_gom_whodd_clusters;

