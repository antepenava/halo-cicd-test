-- liquibase formatted sql
-- changeset HALODB:1764329709892 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_sci_ing_grp_ing.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_sci_ing_grp_ing.sql:null:7bcdb4fb07af3dce14132983ea236c9fe32888b4:create

create table halodb.mpd_sci_ing_grp_ing (
    mpd_sci_ing_grp_ing_id number default halo.seq_mpd_sci_ing_grp_ing_pk.nextval not null enable,
    mpd_substance_id       number,
    master_id              number not null enable,
    revision               number not null enable,
    mpd_sci_ing_grp_id     number not null enable,
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.idx_mpd_sci_ing_grp_ing_master_rev_ak on
    halodb.mpd_sci_ing_grp_ing (
        master_id,
        revision,
        mpd_substance_id
    );

create unique index halodb.pk_mpd_sci_ing_grp_ing on
    halodb.mpd_sci_ing_grp_ing (
        mpd_sci_ing_grp_ing_id
    );

alter table halodb.mpd_sci_ing_grp_ing
    add constraint ak_mpd_sci_ing_grp_ing_master_rev
        unique ( master_id,
                 revision,
                 mpd_substance_id )
            using index halodb.idx_mpd_sci_ing_grp_ing_master_rev_ak enable;

alter table halodb.mpd_sci_ing_grp_ing
    add constraint pk_mpd_sci_ing_grp_ing
        primary key ( mpd_sci_ing_grp_ing_id )
            using index halodb.pk_mpd_sci_ing_grp_ing enable;

