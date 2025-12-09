-- liquibase formatted sql
-- changeset HALODB:1764329708626 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_pi_inspecific_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_pi_inspecific_term_delete_log.sql:null:1de3215c517b499172bcd4e7b71343e71831f018:create

create table halodb.mpd_pi_inspecific_term_delete_log (
    deleted_rowid             varchar2(20 char),
    deleted_by                varchar2(60 char),
    session_id                varchar2(20 char),
    deleted_timestamp         timestamp(6),
    entity_id                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    mpd_pi_inspecific_term_id number not null enable,
    pk                        number default ( halo.seq_mpd_pi_inspecific_term_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.mpd_pi_inspecific_term_delete_log
    add constraint mpd_pi_inspecific_term_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

