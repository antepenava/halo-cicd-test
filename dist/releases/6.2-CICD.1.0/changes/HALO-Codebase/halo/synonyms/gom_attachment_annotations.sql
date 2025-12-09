-- liquibase formatted sql
-- changeset HALO:1764328962367 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_attachment_annotations.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_attachment_annotations.sql:null:c8164911c4c326c143f74f8f18a94bdd7bc6aac1:create

create or replace editionable synonym halo.gom_attachment_annotations for halodb.vw_gom_attachment_annotations;

