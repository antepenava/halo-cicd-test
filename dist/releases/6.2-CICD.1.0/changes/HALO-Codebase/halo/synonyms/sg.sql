-- liquibase formatted sql
-- changeset HALO:1764329000666 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\sg.sql
-- sqlcl_snapshot src/database/halo/synonyms/sg.sql:null:3f498625a549d4d7f17effb1d94a86bdf55e23b9:create

create or replace editionable synonym halo.sg for halodb.vw_sg;

