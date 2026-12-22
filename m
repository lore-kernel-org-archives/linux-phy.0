Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F69F606A688
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 06:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uzw2xE/P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLyrzMTv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NZRAe8mq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aU3fMca5Xu9urNHWSV4KXpmIg9w8klewWkcdL/SDxpE=; b=uzw2xE/P3Ugomi/CZk/Pv3/AIg
	ZF5EpdQCA/zfMwAmb1getcNIZ2YSNVTCuq2+0Q7zGbkrs4YZuxx9IAA+/BiELH7W/UVjex4cjU8sc
	RI9COWx7CHd3pv8tZ6ujXBA9ABoD8OVkoZIMbHSdDiQXJjz+JhWfC9H8rmNYCBswdRW2iK/GLZUYv
	l9ihSWiX2TOI4/ahtNoPdcilumZCdhXKEd2wNFsSseozmVvhRhfrFLEZqpPAWH6P/VcrrVHhF/86x
	ETBGbCVvkiCbLQwQzNkITkV/t7nhWg9kTsX7ZGlD72oVleIHOVWRF8K093t+A3Xed4XWLGtwvMuo5
	5odBQnXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftqN-00000009rgy-1Joo;
	Tue, 22 Dec 2026 06:59:31 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftqL-00000009rge-0YSo
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 06:59:30 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VAS31519498
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 06:59:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=; b=bLyrzMTv3h9pr8nI
	GA9F3HTSWggcThutdEBl09Fa2LPXaeAj5g83RFFHNGM8bco7l/dlPG7hViiCEQJg
	jF8fabVxik4HXDrlMmY9RnVUVOKc+rXcZbJu45Ppla08IaVBz9KMa14DoTwKp+5v
	z1US+UQTbPHeMfXos6pYa0cwlZoTCXaHDVW4cWUzaWb1YL1EULtGwYmG3k45v0US
	QUijmpQrw0lVaZHngwdyXT6sOpK6nmz8Z4wms64AWF4q7TSrPhljVZnxQwI4nECT
	AfmQBgGa+LATcnLuRiOoPTHvma9IuykQAgyNtrLiDzyJchairbgoPkjKjxAx74Q9
	TwM9Zg==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvasjv6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 06:59:27 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-681dd3a0e1bso963573d50.1
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 22:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797922767; cv=none;
        d=google.com; s=arc-20260327;
        b=aGpaZWnaJW4r4ldd2D27skAbjHQxJSN/76IIM2Q2qSjCjI5RrrleRBQrLRwv65psLV
         Ub1pyevwY+XRcHMl2N+/pUe7eAknwli50HPMO+cbnwYN5OiDC6RzCdiZ9GYcsEkhJjbB
         3xnL1YbR11vBd6IhFDA795I8C0t+NaNFADC/7ym3iQ+aY4uA+sQZyfibw+eM81CJEg3a
         qkUIbXVqp6EX0c/mBfxYnBRT42lki4rgp2z+uYSA5EmsZC06HAElt8T5Loksv36AjfaT
         0/5vJwIHHMO+dOfrRNacp+GwXpQrahJT26N8WMN9pjNGCdsrdgoOPJeNyRRaEI5BFRhP
         1e/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=;
        fh=zuEfNXLpW0eGHvHn0Kn100oSJ+IfMZiaRO9JY3quTvo=;
        b=PU8dL99XdNPoGiPWQ2PwurjDRjm2oZIgyjVAgbv1bDwoH2hBXQSDlqqZeXsBONkbQ2
         XSgTBinYpjA56AxKdVhN1VPmyhGgwp99wsSW1RiodwfzBYzzL7d8Jp4h0ETBVrAnSbCZ
         XfFZUdb7aA0dRrQRZUOC3tG/nFV2MEQDPyTrTgPyZmMaYCIDo/ew8jN1LmjGACDNDqmn
         r7fufp40Uv5/v82iIQ83I9BrIbiAGSsw4r3AJy/TzXRfpb/B3jOPtt3B/JO6eJBbZRdN
         k4qdhhSpa9Sf61tsqZu1sZVKPggjSPil8AYEqlDMuHIMeWezg7mDmj4ky55nheP9PcD1
         7VJQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922767; x=1798527567; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=;
        b=NZRAe8mqvv1FYJJI4UlVFd7jKG7XkAOx7nu7DAlPO79Gk9BrExZhbNwdSmKS87I81t
         1/7DGcSczU6xkV6gBaPXYXzdbMC+6wXF3JwbGRooaHEXB1QL5cRqRrtkICdAC0xNiUEd
         mrruzWrcijOAvm0PeBwEGOIwQOsiOocpq7NC6sfT4GppdRcaj0ho9LAnvB9JjcBB7Dmy
         zjC15wr8gtdNw4b8XdnNcLkmqEnWf9vnyEgKAkgQ+kL15gu0vHeC3MRv5Zn49ZBxFPab
         I2IQVXiwyEfQYIAfOV3AwtZbf3R4rlNfWT/S1m9t25IGATn4qifod+PVBCAvMePa6/Qo
         9hKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922767; x=1798527567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gqnyfO6aI67OB1F/rSzMmSdtQIxDo2excE/rRc68IU=;
        b=ilzuWg/n2AamMnX1YlK41kk13UkRunqbruZPkwjsihISOzRml4WCz73/ih5TadAt+X
         dlw8Tv9GIXjYWFrAQ8qDTEtOYnuYaQe6Qre8MRIne2S4yayKUp7p/b1iQcv0wkh4+aeC
         o3yk4QnaYe19IeT9i/uBXHDKav1oHIvmKYsTWfw4l6y99txr0AyO7R6hE3ZjkdRrkWK+
         93dRUHGzyQIGAEwVNOtniAnmFWiVgLLbOT0FFvm6MzEyRyWiOb2juIQa9X/Io/l7lvhx
         GBo0iRIYiwdpMo7YPjIMnQxTQVD9xhmXh3kLWg/sfvrS80xCr+z7A6lHQIdYZ4y+KfZd
         1zeA==
X-Gm-Message-State: AB4q+uGdDYEgHMWPzoqOU+buwG9ndHt3Y2u9bQ5sy4TR2pgF50yjwc4K
	ZxUbElZJMDLAlIAbJTkWts0mTjy7HAU8qKKT0CuuliFd4xhBdC2tMY4IOPNdSE8pFQqn526bB13
	NCm5z4+ICVTAAP3NKSiwDvyW6nF2xVL4J8JMGoVvto9DnuUsASd+bSfnkeu6/8bWtb9XqRKjZvp
	8jiMH2xBnzX1BM0SxlowTUDW2TZFDejvSQ/nbI3yb4nvE=
X-Gm-Gg: AZFdTZdhTPwVNmS+L4uTmfK9ecWY/aj1U9Ovi7UgakyhgEA+roFgNQUNXRk/Yvpwka8
	mHHxg5WczF60bB0uv0070VonAYxX8V4iDwpabrNfdGDjybpiECwmc6cI4M2P3IVza60rJUTjdCU
	mzPpIXAlGREyC45rI0FE2pHmVj5zTLiqeNkmnoaCzDW4Akvd/WLCfU0+IPFuhTNhnq2Fcm
X-Received: by 2002:a05:690e:438d:b0:67e:596:c195 with SMTP id 956f58d0204a3-6820eb887cfmr235285d50.69.1797922767251;
        Mon, 21 Dec 2026 22:59:27 -0800 (PST)
X-Received: by 2002:a05:690e:438d:b0:67e:596:c195 with SMTP id
 956f58d0204a3-6820eb887cfmr235273d50.69.1797922766731; Mon, 21 Dec 2026
 22:59:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-3-f018169fd1ae@oss.qualcomm.com> <sashiko-outbox-281183@kernel.org>
In-Reply-To: <sashiko-outbox-281183@kernel.org>
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:59:15 +0800
X-Gm-Features: Aa3M54orUUUWZ3rF8_4LhfANDj5xXPApK_DCF3ElBAFJ6xguHis-r_eaFZBFHSI
Message-ID: <CALEwO==CsyqM=GsDoGhUgZ-i_MzakJYCt1BgP-yrVGaPJH8MuA@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com, Manivannan Sadhasivam <mani@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a1fcf cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=bGRan-A8IkxxdQ56UrEA:9 a=QEXdDO2ut3YA:10 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX/WcgbRFc0vaL
 M2C+VNn0Gi5oew7B74JLmOjRPaiQO2xETBjSvT9Y5hhfZBtKZz6CzknllY56EyJvQUruJELGZvf
 NiUj57a8iSx6Z0/3oRZLhVVbq+ub//QwBBo5CXBh/cVawf3m8b80Gddv2kEy9CZHWijiwSK/W4V
 JFu6hjYu1EJa6C+dSFetj+vGNrUTDbsIyHt1SeaadaOvCYTyXfWDrBGAflQjC8DwXJMUp21Z286
 NlLklSh/2woQJgTE9H2uHTongsHf3kdKHPznFKM1wQjINWWI0c2lzuUbLyw85baz+/vPcvN54jv
 QRk/ABYin47G6dcVU16oej4dgAYLRIWLrtzxKOYjjH6dQj5MV3TmPHwr2rP7VUDnBSqpDnzkUE3
 md1BZyqh6ys/5ORqk66ch87EUXFAqqan+VfQmQ/SFLuzMgs2tgu74G/MzJJRmOBOX1MKIa28bWL
 Y/6Hqp/eQp8Wxnvbesw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX2/h/FSsQT7qa
 ygo4M0ue6yk5tBsOT7rhxjBArEHdwceCt1DYZ6wTiwgG0ft7hBYZn+40951pzZ9wTVOb67oxXOD
 3Lt/IqxJXuEayEUK0ezJuL3ZoMdwnJk=
X-Proofpoint-GUID: IB5nNdYueQ7oC-lKl80OeLix7_ebs4C0
X-Proofpoint-ORIG-GUID: IB5nNdYueQ7oC-lKl80OeLix7_ebs4C0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_225929_317023_F416C2B2 
X-CRM114-Status: GOOD (  26.83  )
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMjEsIDIwMjYgYXQgNDowNuKAr1BNIDxzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
PiB3cm90ZToKPgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkg
cmV2aWV3IGZvdW5kIDEgcG90ZW50aWFsCj4gaXNzdWUgdG8gY29uc2lkZXI6Cj4gLSBbTWVkaXVt
XSBwaHk6IHFjb206IFNBODc5N1AgNUdCQVNFLVIgZmFpbHMgLUVCVVNZIHdoZW4gcG93ZXJfb24o
KQo+ICAgcHJlY2VkZXMgc2V0X21vZGUoKQo+IC0tCj4KPiBjb21taXQgMjAwZTcxODQ5MTJkOWM3
MzEwNDg4YTdiZDg1Y2YyNDFhYjIxMjBiNQo+IEF1dGhvcjogSmljaGFvIFpodSA8amljaGFvLnpo
dUBvc3MucXVhbGNvbW0uY29tPgo+Cj4gcGh5OiBxY29tOiBzZ21paS1ldGgtc2NtaTogYWRkIFNB
ODc5N1Agc3VwcG9ydAo+Cj4gVGhpcyBjb21taXQgYWRkcyBTQTg3OTdQIHN1cHBvcnQgdG8gdGhl
IFF1YWxjb21tIFNHTUlJIFNDTUkgUEhZIGRyaXZlcgo+IHdpdGggdHdvIFNlckRlcyBwZXJmb3Jt
YW5jZSBkb21haW5zICgic2VyZGVzIiBhbmQgInNlcmRlcy01ZyIpLCByZWplY3RzCj4gZG9tYWlu
IGNoYW5nZXMgd2hpbGUgcG93ZXJlZCBvbiwgYW5kIGFkZHMgYSBzZXRfc3BlZWQoKSBvcCBmb3Ig
VVNYR01JSQo+IGJhbmR3aWR0aCBzY2FsaW5nLgo+Cj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9w
aHkvcXVhbGNvbW0vcGh5LXFjb20tc2dtaWktZXRoLXNjbWkuYyBiL2RyaXZlcnMvcGh5L3F1YWxj
b21tL3BoeS1xY29tLXNnbWlpLWV0aC1zY21pLmMKPiA+IGluZGV4IGJkNGVkMGY4OTZjNjEuLmQx
MjYzYTJhZDg5ZWIgMTAwNjQ0Cj4gPiAtLS0gYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNv
bS1zZ21paS1ldGgtc2NtaS5jCj4gPiArKysgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNv
bS1zZ21paS1ldGgtc2NtaS5jCj4KPiBbIC4uLiBdCj4KPiA+IEBAIC0xNjUsMTUgKzE4OCw2MSBA
QCBzdGF0aWMgaW50IHFjb21fZHdtYWNfc2dtaWlfcGh5X3NjbWlfc2V0X21vZGUoc3RydWN0IHBo
eSAqcGh5LCBlbnVtIHBoeV9tb2RlIG1vZAo+ID4gICAgICAgaWYgKCFtKQo+ID4gICAgICAgICAg
ICAgICByZXR1cm4gLUVJTlZBTDsKPiA+Cj4gPiArICAgICAvKgo+ID4gKyAgICAgICogVGhlIFNl
ckRlcyBpcyBjb25uZWN0ZWQgdG8gYSBmaXhlZC1saW5rIHN3aXRjaCBwb3J0IG9yIHRvIGEgUEhZ
Cj4gPiArICAgICAgKiB1c2luZyBhIHNpbmdsZSBob3N0IGludGVyZmFjZSwgc28gdGhlIG1vZGUg
bmV2ZXIgaGFzIHRvIG1vdmUgdG8KPiA+ICsgICAgICAqIHRoZSBvdGhlciBkb21haW4gd2hpbGUg
cG93ZXJlZCBvbi4gQ2hhbmdpbmcgdGhlIG1vZGUgd2l0aGluIHRoZQo+ID4gKyAgICAgICogc2Ft
ZSBkb21haW4gaXMgc3RpbGwgYWxsb3dlZC4KPiA+ICsgICAgICAqLwo+ID4gKyAgICAgaWYgKG0t
PnBkX2lkeCAhPSBwcml2LT5hY3RpdmVfcGRfaWR4ICYmIHBoeS0+cG93ZXJfY291bnQpIHsKPiA+
ICsgICAgICAgICAgICAgZGV2X2VycihkZXYsICJjYW5ub3QgY2hhbmdlIHBlcmZvcm1hbmNlIGRv
bWFpbiB3aGlsZSBwb3dlcmVkIG9uXG4iKTsKPiA+ICsgICAgICAgICAgICAgcmV0dXJuIC1FQlVT
WTsKPiA+ICsgICAgIH0KPgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IENhbiB0aGlzIGd1YXJkIHJl
amVjdCB0aGUgaW5pdGlhbCBQSFlfSU5URVJGQUNFX01PREVfNUdCQVNFUiBjb25maWd1cmF0aW9u
Cj4gd2l0aCAtRUJVU1kgd2hlbiBwaHlfcG93ZXJfb24oKSBpcyBjYWxsZWQgYmVmb3JlIHBoeV9z
ZXRfbW9kZV9leHQoKT8KPgo+IHFjb21fZHdtYWNfc2dtaWlfcGh5X3NjbWlfcHJvYmUoKSBpbml0
aWFsaXplcyBwcml2LT5hY3RpdmVfcGRfaWR4IHRvIDAKPiAoUERfSURYX1NFUkRFUykgYW5kIHBy
aXYtPnBlcmZfc3RhdGUgdG8gU1BFRURfMTAwMC4gIFRoZSBHZW5lcmljIFBIWSBBUEkKPiAoRG9j
dW1lbnRhdGlvbi9kcml2ZXItYXBpL3BoeS9waHkucnN0KSBhbmQgcWNvbV9ldGhxb3Nfc2VyZGVz
X3Bvd2VydXAoKQo+IGFsbG93IHBoeV9wb3dlcl9vbigpIHRvIHJ1biBiZWZvcmUgcGh5X3NldF9t
b2RlX2V4dCgpLgo+Cj4gV2hlbiBwaHlfcG93ZXJfb24oKSBydW5zIGZpcnN0IG9uIFNBODc5N1As
IGl0IHZvdGVzIFNQRUVEXzEwMDAgb24gZG9tYWluIDAKPiBhbmQgaW5jcmVtZW50cyBwaHktPnBv
d2VyX2NvdW50LiAgVGhlIGZpcnN0IHBoeV9zZXRfbW9kZV9leHQoKSBmb3IKPiBQSFlfSU5URVJG
QUNFX01PREVfNUdCQVNFUiAoUERfSURYXzVHX1NFUkRFUykgdGhlbiBmYWlscyB3aXRoIC1FQlVT
WSwKPiBicmVha2luZyA1R0JBU0UtUiBicmluZ3VwLgo+Cj4gRm9yIDEwR0JBU0UtUiBhbmQgVVNY
R01JSSwgY2FsbGluZyBwaHlfcG93ZXJfb24oKSBmaXJzdCBhbHNvIHZvdGVzIHRoZQo+IFNBODI1
NVAgU1BFRURfMTAwMCBsZXZlbCBvbiBkb21haW4gMCBiZWZvcmUgYW55IG1vZGUgaXMgc2V0LiAg
RGVmZXJyaW5nCj4gdGhlIHBlcmZvcm1hbmNlIHN0YXRlIHZvdGUgdW50aWwgc2V0X21vZGUoKSBy
dW5zIHdoZW4gbm8gbW9kZSBoYXMgYmVlbgo+IGNvbmZpZ3VyZWQgeWV0IHdvdWxkIGF2b2lkIGJv
dGggcHJvYmxlbXMuCj4KClllcywgeW91J3JlIHJpZ2h0LiBwaHkucnN0IGFsbG93cyBwaHlfcG93
ZXJfb24oKSBiZWZvcmUKcGh5X3NldF9tb2RlX2V4dCgpLCBhbmQgdGhlIGRyaXZlciBzaG91bGQg
aGFuZGxlIHRoYXQgb3JkZXIuCgpJJ2xsIGRvIHdoYXQgeW91IHN1Z2dlc3QgaW4gdjM6IHBvd2Vy
X29uKCkgd29uJ3Qgdm90ZSB1bnRpbCBhIG1vZGUKaGFzIGJlZW4gc2V0LCBhbmQgdGhlIGRvbWFp
biBjaGVjayBvbmx5IGFwcGxpZXMgb25jZSBhIGxldmVsIGhhcyBiZWVuCnZvdGVkLiBTbyB0aGUg
Zmlyc3Qgc2V0X21vZGUoKSBjYW4gc3RpbGwgcGljayB0aGUgNUcgZG9tYWluIGFmdGVyCnBvd2Vy
X29uKCksIGFuZCAxMEdCQVNFLVIgYW5kIFVTWEdNSUkgbm8gbG9uZ2VyIGdldCBhIFNQRUVEXzEw
MDAgdm90ZQpvbiBkb21haW4gMCBiZWZvcmUgdGhlaXIgbW9kZSBpcyBzZXQuIFRoZSBvcmlnaW5h
bCBTQTgyNTVQIGRyaXZlcgpkaWRuJ3Qgdm90ZSBiZWZvcmUgc2V0X21vZGUoKSBlaXRoZXIuCgpC
ZXN0IFJlZ2FyZHMsCkppY2hhbyBaaHUKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4
LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
