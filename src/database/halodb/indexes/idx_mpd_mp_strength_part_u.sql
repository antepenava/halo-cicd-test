create index halodb.idx_mpd_mp_strength_part_u on
    halodb.mpd_mp (
        strength_part
    );


-- sqlcl_snapshot {"hash":"f95f5048fe11bcc39fedc1c47896003603918e72","type":"INDEX","name":"IDX_MPD_MP_STRENGTH_PART_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_STRENGTH_PART_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>STRENGTH_PART</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}