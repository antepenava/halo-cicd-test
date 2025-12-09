-- liquibase formatted sql
-- changeset HALO:1764328997629 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_st_admin_route.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_st_admin_route.sql:null:d9cebc424e5d2e05d7f3fdd4e5f00a8ce787abd4:create

create or replace editionable synonym halo.mpd_st_admin_route for halodb.vw_mpd_st_admin_route;

