Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A000E606A68A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 14:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x16bUENk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYNuD8/a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXHhWqVJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vd5zxDvX0Bj5xJCUuDgzfBoz2CgDtIZkA37sRsNHLW0=; b=x16bUENk261BLs6qo+J6hIseIe
	8uc6SND9sHDYmWFfpbTxWAJCexaQ4eFMpj1QZFiyfr30BEh27W0XHOIiM/OeoubqvnyXjsoNFk78W
	cmZ59scgdnjSNBU0NF0WYhFV1gwQiwvKSGGUMVGdzAyISsr18Wjh20X6P4cyAhb+HZU0WlHI2tOJ6
	kWVh8s9b9GI9HZ45qbnwBLGRaiSbAOmnM6dZn3tx4WSlofd1IYzMfsI7+xAEOBwCKJNZmcyw7wLWs
	TQDP35wlhUZDfv3R2jDQ/YkgLHbOtUgvvk1bHT31EDaEXeOAFSLi7kbowCD07aLUzsp8TViYBmaAZ
	4CtFQlsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1jo-00000000zi6-3jPo;
	Fri, 11 Dec 2026 14:36:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1jl-00000000zft-30w7
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 14:36:43 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pBWZ2380282
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 14:36:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=; b=BYNuD8/aon/EoxKO
	1KbNfd6yeehYddGmcvcgbifH4B6dXjG8kXjKVrlI0KlDZb9FRetg8NRvuYSw+0z8
	rEyOl+Wtwvzcv0eW8z92PTqPikAfGhcqQMY8ue0DD1ZtfIcHb+9tB2MwOmC8ZK2O
	cmaBmS35hJAk1NKDW0Gn2Y3MrveW5I54RMEqsjOsVGSQjaknd/dnaOLiy1x8pXep
	hiG51PaWy/60HMaa78h8/rybu/Mt1T8KEEf+axbjzEWPfHMSrZ+lOCgtgCt8US+Y
	BAcIwAkJoZFa92ywYenAl8OyE886KYVi4JD2akTimfOnQ2LeHNLYsfIufHJu0oCB
	VQAF8g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbasjm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 14:36:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040c6e0ceso9299355ad.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 06:36:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999800; cv=none;
        d=google.com; s=arc-20260327;
        b=iyFfyRvsD2yMXaN2yAbbcncDKsdq6O3LyNCvMJ1uNX9noLEOdfboDPXmOaDMHqz+zH
         I2eghELtCOS4iWvzC1ZHnEWtcMaVtZPE3uqE9rWAYCm5t5E9v9lL+ySO6JtW+GKjSPqq
         aC64eesko0cKie0/211Kv4OLOx8oh6BafR9Sm8ytWkvAZ/XlsdMldomozBnv8bBhIZnb
         Zc9nbcOJ2yyy6VkgyoeLJ2mVRHCvzVRNh1AdMq4hMycr8d8vws9Nu+RHR/GvAgoy0KTP
         6rJz4AfOae4q+Tx2ho3XGcf0y3sfhRfNcQbf9kCAz6kyUcOR+OS59ye9bI2YCsgOi6DG
         AzmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        fh=QKWj9sBoM6vN32sVrDfHwhcqmqQPh/11Yrwi/QMWj+8=;
        b=oibvDWYoyTUQBiKRvwxDGSeVH5mG4WQQn8Bgt3IW+liEAhDkNxcQI9kx/QKboZCGtl
         4F2/Erdgz9axro1TptTSsu8KBm10PVC7J55Z3JwKT/6JKJvcWLmVg5bGjr6PgkiJcuiC
         iaZuS8NmZjk77lyp7aJBRpduU+B6Z0vHoKPoIbJxbTe8KPtDJE+h/fzGVys7B8tU7Qgb
         dpXl6paPHhS2p7/b8zT4hRG3dvVuFElPssqF5B0CJFPCugJZrdZu1usAEA53P4R7r2ja
         NfYcrpEYgF1XRlV8gCnYweXlMTNP50Oz6e0fCPRmbwvumpQakn6thfpKwgBzN3NOlu9c
         WXZw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999800; x=1797604600; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=PXHhWqVJ0pCBUgP88/mfxtT1nfVO5NEGl9jerD7sPn7e5EES8RM9cbr3TgqmJdPJlC
         G0BhP9NYi42OQvIsGF7P0atA6MMR9ZkxvQMQENvOmVW0UmwjXW66rYv597K++u9tFvBW
         hiLrpbMpd2NdQMk7gGBtIOhUabuZ4rl3Pp0l7DFEhtOp5T3YOA/EeYVXcGMwHszgvfB8
         +CjtaQYQxCSNWhwfk2UtHY4Ta0DzIgMSR37hdBg6zaVHPVKUcIiQ3LxZNCsU3ccK8dBB
         iFS7LOISmPInr/oJcL9x95pLkHxu+5uI8ZmHCTRZOZeOTLengKzEXZzTNCbuN2l6LoUw
         b+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999800; x=1797604600;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=MJsIhbb8T+sVbMH5bgGVYMWXloRHzMfGdbJgTWJpuiqwke+HDJtbXAwcwZy3Cp2L8s
         B9ZV8lA0q1dAr6uCxjZ40cj/ltwMzS6vJwulKioeGmj9alKM2bek05hCZDXiE8Z6zjqp
         3JHjeU3nnnVFRzYXTsfu7j0ACxgdf4Iky4SSxJ0FoSmngtG/LHE0NPp766pkBc9uUSau
         QN70Gu4lkAEWhwFeGAKQ4LfgHxhl4GtoMmuwwDeq3a00aIjufDpj3Ot1aTyHe63ivd+F
         C3Ls9bOlej96p7E2xHWyEdupEiIb3Q7udLluRNiWsVQWI27/WCGwpNc7SaBtCDSVeAL5
         7z7A==
X-Forwarded-Encrypted: i=1; AL+hErFr9vFJcJRCyeo5fRwza/kAbFvAVnj3SGtlzYBLbbxZVSGdcq73P0w7wW4JoMNGp3Zf63IgSkFwcYI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEEKecOtOdok2Lx/Go6ZxOZKkguH6p3ig4uVvwC/1QA/8hGqXdu
	KuH6cdMaolsIwvrFZaOBi+p0CQsGZFqYe6Uji8x9g98fXXTNgS7ZSUW77WnC5UHKLM7C+vOf8SP
	L5HvXMfnmqU4CualzaSxDet4sxRYWhZw1MOHBJUZXyztqZkoccmW8C2iWQ480RsQTxwcSi7vpUO
	NJWlaWeCWFUX6H8wcN5P3D8VZZ10jl0LWn96sUoVa/vaU=
X-Gm-Gg: AZFdTZcE6L1K7kiCTIlqsLh+h7VIqhaa1yyNDXuTysOhU7bXxisaI/GRPDkYKGvgcJM
	56YS15ddjvmOQYx5SS8hHIb1/rXUgJjXQr4EALRJTEZKJvmv7EHxx7Wb/4ddVwohAkt5EXWzvel
	vNwHBio+xfaOglLxBcSFQ5aqen85+94TsgXSQcV7iarTZPHfIJC7D1OmMI8Yr9Hia8vr3+
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id d9443c01a7336-2f47bc32f35mr29220995ad.28.1796999800496;
        Fri, 11 Dec 2026 06:36:40 -0800 (PST)
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id
 d9443c01a7336-2f47bc32f35mr29220625ad.28.1796999799879; Fri, 11 Dec 2026
 06:36:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:36:28 +0100
X-Gm-Features: Aa3M54r3fSdbZdQXFJMx8ooA1oXuNvTQ5sS4KOPOxfnnW2TdUTdcAThe0_NQ8lM
Message-ID: <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfXxBuqAr4nawZU
 TM49HDiZJaRskYVzkXdKEl4uGHphUEWALmEqMrrSxBOx9BO6uh3m0BiKjpRtTg8HIobE21t3TEz
 lQNB12mPPpDsTnJFSB4RoWczbGDih54=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX6axraW0vnkkO
 q8owGLqASYTKagXfV8FmnaJlgbC7wiIuRnkJG7+pNt1gbMPcWc6GINJtsx1kV/LAC07Ng6qo43H
 nmLToTJkOfFVPg4W4GgekVtImqHbZ43l15otppKor5d4ef5fgpbat2LFQ+NsUs/dqcqUesXGX58
 34S8M+cpWHZKCLmwDuBM29lhChSO0z3bmrE9IFc3A9R8IA8U+QvvxatOigTh/ZfGrFlLkUvHm6B
 Z7+M3qfaLrufBPz2UHGE+CDYj/OKmohHfRJFxokyTQIPC6Y762Kdk+z4fOp4SElgqZ7XAj9OMcO
 XhvEz1Qzii/IX8YtSJjg+AilTD0fkA6mpqJTF8Z7U6Z09eM8fwb0Vo2bDJ8QVSVS2rl0AGafdCg
 G6m08kxaQemU0+mLsDHz72fPbUZr1ODcpYE5gf6bY0SH0E4G9M41/gVSNdUstDpsbCgfKPKvG98
 EA4iOHLXks79iGACANA==
X-Proofpoint-ORIG-GUID: 5BNEImNPwargyYVZu3ax9lgBnwUK8A7D
X-Proofpoint-GUID: 5BNEImNPwargyYVZu3ax9lgBnwUK8A7D
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c0a79 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=zH7TnIvAWWhA1n-d4cAA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_063641_816274_F1C640BC 
X-CRM114-Status: GOOD (  27.71  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCA5OjE04oCvUE0gUm9uYWxkIENsYXZlYXUgdmlhIEI0IFJl
bGF5CjxkZXZudWxsK2xpbnV4LWtlcm5lbC1kZXYuYWxpZWwuZnJAa2VybmVsLm9yZz4gd3JvdGU6
Cj4KPiBGcm9tOiBSb25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KPgo+
IFdoZW4gYSBwb3dlciBkb21haW4gaXMgZm91bmQgYWxyZWFkeSBwb3dlcmVkIG9uIGF0IHByb2Jl
IHRpbWUgKHR5cGljYWxseQo+IHRoZSBWUFUgZG9tYWluIGxlZnQgZW5hYmxlZCBieSB0aGUgYm9v
dGxvYWRlciksIHRoZSBkcml2ZXIgcmVnaXN0ZXJzIHRoZQo+IGdlbnBkIGluIHRoZSBPTiBzdGF0
ZSB3aXRoIEdFTlBEX0ZMQUdfQUxXQVlTX09OIGFuZCBuZXZlciBjYWxscwo+IG1lc29uX2VlX3B3
cmNfb24oKS4gQXMgYSByZXN1bHQsIHRoZSBtZW1vcnkgcG93ZXItZG93biBiaXRzIG9mIHRoZSBk
b21haW4KPiBhcmUgbm90IHRvdWNoZWQuCj4KPiBwd3JjX2VlX2lzX3Bvd2VyZWRfb2ZmKCkgb25s
eSBjaGVja3MgdGhlIHRvcC1sZXZlbCBzbGVlcCBiaXQsIHNvIGEKPiBib290bG9hZGVyIHRoYXQg
ZW5hYmxlZCB0aGUgVlBVIHdpdGhvdXQgd2FraW5nIGV2ZXJ5IG1lbW9yeSBibG9jawo+IGxlYXZl
cyB0aG9zZSBtZW1vcmllcyBwb3dlcmVkIGRvd24sIGFuZCBub3RoaW5nIGluIHRoZSBnZW5wZCBm
cmFtZXdvcmsKPiB3aWxsIHdha2UgdGhlbSBzaW5jZSBwbV9ydW50aW1lX3Jlc3VtZV9hbmRfZ2V0
KCkgaXMgYSBuby1vcCBmb3IgYW4KPiBhbHdheXMtb24gZG9tYWluLgo+Cj4gVGhpcyBpcyBhIHBy
ZXBhcmF0b3J5IGNoYW5nZTogYSBmb2xsb3dpbmcgcGF0Y2ggZHJvcHMgdGhlIGV4cGxpY2l0Cj4g
SEhJX01FTV9QRF9SRUcwIHdyaXRlIGZyb20gdGhlIG1lc29uX2R3X2hkbWkgZHJpdmVyLCB3aGlj
aCByZWxpZXMgb24gdGhlCj4gcG93ZXIgZG9tYWluIHRvIHBvd2VyIHRoZSBIRE1JVFggbWVtb3J5
Lgo+Cj4gU2lnbmVkLW9mZi1ieTogUm9uYWxkIENsYXZlYXUgPGxpbnV4LWtlcm5lbC1kZXZAYWxp
ZWwuZnI+CgpUaGlzIGxvb2tzIGxpa2UgYSBzdGFuZGFsb25lIGltcHJvdmVtZW50IGZvciB0aGUg
cG1kb21haW4gZHJpdmVyIHRoYXQKSSBjb3VsZCBwaWNrIHVwIGZvciB2Ny41PyBQbGVhc2UgbGV0
IG1lIGtub3cgaWYgeW91IHdhbnQgbWUgdG8gcXVldWUKdGhpcy4KCktpbmQgcmVnYXJkcwpVZmZl
CgoKPiAtLS0KPiAgZHJpdmVycy9wbWRvbWFpbi9hbWxvZ2ljL21lc29uLWVlLXB3cmMuYyB8IDE5
ICsrKysrKysrKysrKysrLS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDE0IGluc2VydGlvbnMoKyks
IDUgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9wbWRvbWFpbi9hbWxvZ2lj
L21lc29uLWVlLXB3cmMuYyBiL2RyaXZlcnMvcG1kb21haW4vYW1sb2dpYy9tZXNvbi1lZS1wd3Jj
LmMKPiBpbmRleCAzMzhmNzBkNzdiZjAuLmIzYWU1Y2Q3YmVhOCAxMDA2NDQKPiAtLS0gYS9kcml2
ZXJzL3BtZG9tYWluL2FtbG9naWMvbWVzb24tZWUtcHdyYy5jCj4gKysrIGIvZHJpdmVycy9wbWRv
bWFpbi9hbWxvZ2ljL21lc29uLWVlLXB3cmMuYwo+IEBAIC0zOTIsMTEgKzM5MiwyMSBAQCBzdGF0
aWMgaW50IG1lc29uX2VlX3B3cmNfb2ZmKHN0cnVjdCBnZW5lcmljX3BtX2RvbWFpbiAqZG9tYWlu
KQo+ICAgICAgICAgcmV0dXJuIDA7Cj4gIH0KPgo+ICtzdGF0aWMgdm9pZCBtZXNvbl9lZV9wd3Jj
X21lbV9wb3dlcl91cChzdHJ1Y3QgbWVzb25fZWVfcHdyY19kb21haW4gKmRvbSkKPiArewo+ICsg
ICAgICAgaW50IGk7Cj4gKwo+ICsgICAgICAgZm9yIChpID0gMDsgaSA8IGRvbS0+ZGVzYy5tZW1f
cGRfY291bnQ7IGkrKykKPiArICAgICAgICAgICAgICAgcmVnbWFwX3VwZGF0ZV9iaXRzKGRvbS0+
cHdyYy0+cmVnbWFwX2hoaSwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGRv
bS0+ZGVzYy5tZW1fcGRbaV0ucmVnLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgZG9tLT5kZXNjLm1lbV9wZFtpXS5tYXNrLCAwKTsKPiArfQo+ICsKPiAgc3RhdGljIGludCBt
ZXNvbl9lZV9wd3JjX29uKHN0cnVjdCBnZW5lcmljX3BtX2RvbWFpbiAqZG9tYWluKQo+ICB7Cj4g
ICAgICAgICBzdHJ1Y3QgbWVzb25fZWVfcHdyY19kb21haW4gKnB3cmNfZG9tYWluID0KPiAgICAg
ICAgICAgICAgICAgY29udGFpbmVyX29mKGRvbWFpbiwgc3RydWN0IG1lc29uX2VlX3B3cmNfZG9t
YWluLCBiYXNlKTsKPiAtICAgICAgIGludCBpLCByZXQ7Cj4gKyAgICAgICBpbnQgcmV0Owo+Cj4g
ICAgICAgICBpZiAocHdyY19kb21haW4tPmRlc2MudG9wX3BkKQo+ICAgICAgICAgICAgICAgICBy
ZWdtYXBfdXBkYXRlX2JpdHMocHdyY19kb21haW4tPnB3cmMtPnJlZ21hcF9hbywKPiBAQCAtNDA0
LDEwICs0MTQsNyBAQCBzdGF0aWMgaW50IG1lc29uX2VlX3B3cmNfb24oc3RydWN0IGdlbmVyaWNf
cG1fZG9tYWluICpkb21haW4pCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBw
d3JjX2RvbWFpbi0+ZGVzYy50b3BfcGQtPnNsZWVwX21hc2ssIDApOwo+ICAgICAgICAgdWRlbGF5
KDIwKTsKPgo+IC0gICAgICAgZm9yIChpID0gMCA7IGkgPCBwd3JjX2RvbWFpbi0+ZGVzYy5tZW1f
cGRfY291bnQgOyArK2kpCj4gLSAgICAgICAgICAgICAgIHJlZ21hcF91cGRhdGVfYml0cyhwd3Jj
X2RvbWFpbi0+cHdyYy0+cmVnbWFwX2hoaSwKPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHB3cmNfZG9tYWluLT5kZXNjLm1lbV9wZFtpXS5yZWcsCj4gLSAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBwd3JjX2RvbWFpbi0+ZGVzYy5tZW1fcGRbaV0ubWFzaywgMCk7
Cj4gKyAgICAgICBtZXNvbl9lZV9wd3JjX21lbV9wb3dlcl91cChwd3JjX2RvbWFpbik7Cj4KPiAg
ICAgICAgIHVkZWxheSgyMCk7Cj4KPiBAQCAtNDc4LDYgKzQ4NSw4IEBAIHN0YXRpYyBpbnQgbWVz
b25fZWVfcHdyY19pbml0X2RvbWFpbihzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2LAo+ICAg
ICAgICAgICAqIHByZXBhcmUvZW5hYmxlIGNvdW50ZXJzIHdvbid0IGJlIGluIHN5bmMuCj4gICAg
ICAgICAgICovCj4gICAgICAgICBpZiAoZG9tLT5udW1fY2xrcyAmJiBkb20tPmRlc2MuaXNfcG93
ZXJlZF9vZmYgJiYgIWRvbS0+ZGVzYy5pc19wb3dlcmVkX29mZihkb20pKSB7Cj4gKyAgICAgICAg
ICAgICAgIG1lc29uX2VlX3B3cmNfbWVtX3Bvd2VyX3VwKGRvbSk7Cj4gKwo+ICAgICAgICAgICAg
ICAgICByZXQgPSBjbGtfYnVsa19wcmVwYXJlX2VuYWJsZShkb20tPm51bV9jbGtzLCBkb20tPmNs
a3MpOwo+ICAgICAgICAgICAgICAgICBpZiAocmV0KQo+ICAgICAgICAgICAgICAgICAgICAgICAg
IHJldHVybiByZXQ7Cj4KPiAtLQo+IDIuNTYuMQo+Cj4KCi0tIApsaW51eC1waHkgbWFpbGluZyBs
aXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
