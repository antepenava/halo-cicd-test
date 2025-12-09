-- liquibase formatted sql
-- changeset HALODB:1764329714032 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_substance_subid.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_substance_subid.sql:null:df6d1f1b4d4cd20402e905353bb083535bc2fed7:create

create table halodb.mpd_substance_subid (
    mpd_substance_subid_id number default halo.seq_mpd_substance_subid_pk.nextval not null disable,
    mpd_substance_id       number not null disable,
    mpd_st_source_id       number,
    public_subid           varchar2(500 char),
    sender_local_code      varchar2(60 char),
    last_modified_date     timestamp(6) default current_timestamp not null disable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
);

alter table halodb.mpd_substance_subid add constraint pk_mpd_substance_subid primary key ( mpd_substance_subid_id ) disable;

alter table halodb.mpd_substance_subid
    add constraint unq_mpd_substance_subid unique ( mpd_substance_id,
                                                    public_subid,
                                                    mpd_st_source_id ) disable;

