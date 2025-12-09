-- liquibase formatted sql
-- changeset HALODB:1764329630682 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\fk_mpd_st_source_id.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/fk_mpd_st_source_id.sql:null:db3e458de2a81a5f960b67679ed569dc22d11ebe:create

alter table halodb.mpd_pi
    add constraint fk_mpd_st_source_id
        foreign key ( mpd_st_source_id )
            references halodb.mpd_st_source ( mpd_st_source_id )
        disable;

