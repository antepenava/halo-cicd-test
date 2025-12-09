-- liquibase formatted sql
-- changeset HALO:1764324641362 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_attachments_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_attachments_seq.sql:null:8acf5890905688e64a46ec5e514800c1523f7705:create

grant alter on halo.gom_attachments_seq to halodb;

grant select on halo.gom_attachments_seq to halodb;

-- grant select on halo.gom_attachments_seq to insiferoot;

