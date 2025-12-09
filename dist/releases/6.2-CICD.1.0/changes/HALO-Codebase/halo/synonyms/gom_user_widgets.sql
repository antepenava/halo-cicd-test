-- liquibase formatted sql
-- changeset HALO:1764328978586 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_user_widgets.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_user_widgets.sql:null:63366b83263ff0d89a5949e5274b1591da232eac:create

create or replace editionable synonym halo.gom_user_widgets for halodb.vw_gom_user_widgets;

