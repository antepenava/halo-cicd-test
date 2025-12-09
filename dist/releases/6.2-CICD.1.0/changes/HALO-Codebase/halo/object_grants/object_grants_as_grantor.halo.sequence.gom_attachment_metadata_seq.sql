-- liquibase formatted sql
-- changeset HALO:1764324641321 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_attachment_metadata_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_attachment_metadata_seq.sql:null:c089e457965262b200d3040d4713f3985737fe8c:create

grant alter on halo.gom_attachment_metadata_seq to halodb;

grant select on halo.gom_attachment_metadata_seq to halodb;

-- grant select on halo.gom_attachment_metadata_seq to insiferoot;

