#if HAS_AVX2_IMPL
#define AVX512 __attribute__((target("avx512f,avx2")))
static AVX512 inline __m512i load16(const uint8_t *p) { __m256i v=_mm256_loadu_si256((const __m256i*)p); return _mm512_cvtepu16_epi32(_mm256_and_si256(v,_mm256_set1_epi16(255))); }
static AVX512 inline __m512i add512(__m512i a,__m512i b){return _mm512_add_epi32(a,b);}
static AVX512 inline __m512i avg2_512(__m512i a,__m512i b){return _mm512_srli_epi32(add512(a,b),1);}
static AVX512 inline __m512i avg4_512(__m512i a,__m512i b,__m512i c,__m512i d){return _mm512_srli_epi32(add512(add512(a,b),add512(c,d)),2);}
static AVX512 inline __m512i vg512(__m512i r,__m512i g,__m512i b){
 __m512i v=add512(add512(_mm512_mullo_epi32(r,_mm512_set1_epi32(8414)),_mm512_mullo_epi32(g,_mm512_set1_epi32(16519))),_mm512_mullo_epi32(b,_mm512_set1_epi32(3208)));
 v=_mm512_srli_epi32(add512(v,_mm512_set1_epi32(524544)),9);v=_mm512_min_epi32(_mm512_slli_epi32(v,1),_mm512_set1_epi32(32767));
 v=_mm512_srai_epi32(add512(_mm512_mullo_epi32(v,_mm512_set1_epi32(19078)),_mm512_set1_epi32(-39084288)),14);
 v=_mm512_srai_epi32(add512(v,_mm512_set1_epi32(64)),7);return _mm512_max_epi32(_mm512_setzero_si512(),_mm512_min_epi32(v,_mm512_set1_epi32(255)));
}
static AVX512 void blocks16(const uint8_t*s,ptrdiff_t st,uint8_t*d,ptrdiff_t dt,int fmt){
 const uint8_t *a=s-st,*b=s,*c=s+st,*e=s+2*st;
 __m512i am=load16(a-1),a0=load16(a),ap=load16(a+1),bm=load16(b-1),b0=load16(b),bp=load16(b+1),b2=load16(b+2),cm=load16(c-1),c0=load16(c),cp=load16(c+1),c2=load16(c+2),e0=load16(e),ep=load16(e+1),e2=load16(e+2);
 __m512i r0,r1,r2,r3,g0,g1,g2,g3,z0,z1,z2,z3;
 if(fmt<2){r0=avg4_512(am,ap,cm,cp);g0=avg4_512(a0,bm,bp,c0);z0=b0;
 r1=avg2_512(ap,cp);g1=bp;z1=avg2_512(b0,b2);r2=avg2_512(cm,cp);g2=c0;z2=avg2_512(b0,e0);
 r3=cp;g3=avg4_512(bp,c0,c2,ep);z3=avg4_512(b0,b2,e0,e2);}
 else {__m512i a2=load16(a+2),em=load16(e-1);
 r0=avg2_512(a0,c0);g0=b0;z0=avg2_512(bm,bp);
 r1=avg4_512(a0,a2,c0,c2);g1=avg4_512(ap,b0,b2,cp);z1=bp;
 r2=c0;g2=avg4_512(b0,cm,cp,e0);z2=avg4_512(bm,bp,em,ep);
 r3=avg2_512(c0,c2);g3=cp;z3=avg2_512(bp,ep);}
 int swap=fmt==0||fmt==3;
 __m512i y00=vg512(swap?z0:r0,g0,swap?r0:z0),y01=vg512(swap?z1:r1,g1,swap?r1:z1);
 __m512i y10=vg512(swap?z2:r2,g2,swap?r2:z2),y11=vg512(swap?z3:r3,g3,swap?r3:z3);
 int t0[16],t1[16],t2[16],t3[16];_mm512_storeu_si512((__m512i*)t0,y00);_mm512_storeu_si512((__m512i*)t1,y01);_mm512_storeu_si512((__m512i*)t2,y10);_mm512_storeu_si512((__m512i*)t3,y11);
 for(int i=0;i<16;i++){d[2*i]=t0[i];d[2*i+1]=t1[i];d[dt+2*i]=t2[i];d[dt+2*i+1]=t3[i];}
}
#endif
