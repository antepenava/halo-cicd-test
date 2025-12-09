create unique index halodb.pk_mpd_mp_license on
    halodb.mpd_mp_license (
        mpd_mp_license_id
    );


-- sqlcl_snapshot {"hash":"b904880d15d08dfe561d6ab088c226879e651b96","type":"INDEX","name":"PK_MPD_MP_LICENSE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>PK_MPD_MP_LICENSE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_LICENSE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_LICENSE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}