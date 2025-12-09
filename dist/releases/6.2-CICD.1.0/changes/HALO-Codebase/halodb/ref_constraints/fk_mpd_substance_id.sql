-- liquibase formatted sql
-- changeset HALODB:1764329630740 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\fk_mpd_substance_id.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/fk_mpd_substance_id.sql:null:421b7ca2a3e01d3ea4badb191f53aa733ba0eeeb:create

alter table halodb.mpd_pi
    add constraint fk_mpd_substance_id
        foreign key ( mpd_substance_id )
            references halodb.mpd_substance ( mpd_substance_id )
        disable;

