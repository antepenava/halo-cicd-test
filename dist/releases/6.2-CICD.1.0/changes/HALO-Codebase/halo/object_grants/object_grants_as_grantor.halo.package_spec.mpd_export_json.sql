-- liquibase formatted sql
-- changeset HALO:1764324625577 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.package_spec.mpd_export_json.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.package_spec.mpd_export_json.sql:null:df0a92864e9acf1d0f8548b27c26405c1afac4c0:create

grant execute on halo.mpd_export_json to halodb;

-- grant execute on halo.mpd_export_json to insiferoot;

-- grant execute on halo.mpd_export_json to utplsql3;

