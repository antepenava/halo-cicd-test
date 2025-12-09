-- liquibase formatted sql
-- changeset HALO:1764324642128 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_document_folders_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_document_folders_seq.sql:null:154f499570a17d7a81019614941de67ea2b2df5e:create

grant alter on halo.gom_document_folders_seq to halodb;

grant select on halo.gom_document_folders_seq to halodb;

-- grant select on halo.gom_document_folders_seq to insiferoot;

