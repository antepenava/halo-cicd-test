-- liquibase formatted sql
-- changeset HALO:1764324644002 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_master_keywords_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_master_keywords_seq.sql:null:5ac57b770b6fd04c4a630449766259b84d18455c:create

grant alter on halo.gom_master_keywords_seq to halodb;

grant select on halo.gom_master_keywords_seq to halodb;

-- grant select on halo.gom_master_keywords_seq to insiferoot;

