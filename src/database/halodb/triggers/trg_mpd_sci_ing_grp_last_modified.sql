create or replace editionable trigger halodb.trg_mpd_sci_ing_grp_last_modified before
    insert or update on halodb.mpd_sci_ing_grp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sci_ing_grp_last_modified enable;


-- sqlcl_snapshot {"hash":"1a78de8a523b4d3fc23983e2fd92deec010c6eaa","type":"TRIGGER","name":"TRG_MPD_SCI_ING_GRP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}