Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A8F606A33C
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 11:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ol9mAU0C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oBx15SaW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bx622983
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nrHxdXljEtiXYVty6Tu4UD+VJqvZs2VKq7RAamfVGn4=; b=Ol9mAU0Cuv/7cRKqMFi8Wg54N2
	g6ZTdjBGpANFRGo/vCFOky12On2GBVU9rimf9CuqEYaxwGTF8Sa7ofxg1PEgYIUkyRiWSHQFPOymA
	9EfJg5d+AVfQ9OHBlRXeg1r8oBSohkOGBqVaLA4s9vyavs5C+36yQkKzlivIR1DVIGBtW86mpauJy
	52TsR4C+gSlBUh+72vB2ruu6+NUd0M1dM7UR6SK9ye0DHVE3wF/qIkhvUHIVtXsiSbUinh8smdRRp
	W9EP0hhD0mFUYP9uF70Usi19mjnJEbButyHDI2ByR3iefVmYySgBUfrubq5Fco2IXBVn5tVKkW85Y
	db/9yFAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiBY-0000000BH1q-2Rxu;
	Wed, 02 Dec 2026 11:07:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiBW-0000000BH0f-0dcG
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 11:07:39 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B52wW2143283
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 11:07:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=; b=oBx15SaWDdABfNZJ
	HO9sWzXk2nC0PQNGBzDpM1n0r0UWl4lkMHwRDeLdOCNcOoL1cAeOTRWfTBmi3He+
	Kht3WQGqOrIFg1enrXWkOM16P4JDLlaAEYwpkGlB5040dk0+ZAY+A0k+kv1rfhIG
	mwGy38KP49E/MS0D6VGCfZ+y9GLZC1+NGiSOZJoZsfLaoesAIF1U/TqyOFYHbrXN
	fYwCcF+is3/LoLBGC+7QNi30I9jOukPOVHYyEvLM2Fjp1Z/+zyJHeWqz38eLTvki
	zj98eNut0r8Uh/lMLY3QkYqhAxMZxjHh+GcB6mxyO1W5PeSQOVSHR0bhxqJ9weAJ
	FpaIuw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56g0ar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 11:07:36 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c950b47ffso205537721cf.2
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 03:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209656; x=1796814456; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=bx622983/cyWlG2zFatlZ2qBzfGvMQjEqh6U1J8AZZ5xkdlbNCwjmzGyLJKlcbRWTU
         6IJGKJn1WVvjYcNDPmU/sqdlE31CdrN5zbJbe+1djYgW7UaiQCif0icU7ORByE25a2JP
         VlmWmovtZ5MyOOklL/NJQgHczFHDQryq26mD7VKEdi3/4AD+OJt90P1Gyq36CEOp6LpD
         UQSf5GA5QPI/681/jXocXQ5ePVxl3+dHtYjyjAki1DvoZXiRIyKhwqV8jGJSt3838PK1
         1cu8PcmPEhZzbdaKm9FSWgvcxgEVCXocMcaXpJ3FuAKAZM5KMl6AUEVbr3QZ3Yiik9Lq
         /8uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209656; x=1796814456;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TpTr/jOu+Q43uolkJdVs3OZqh0iBW77i0XzYlEiWFiE=;
        b=wvjFlRDnO5jjB8JFKCLf8N7zJxvlS1GVbT6mSgwziX+1zQYpgWmUC6d7+TASoRXlHj
         E3tYCUeWYZ3ITdar8nbTooqhmaw9zpMb7EVGP3e59OZ2Gn6nLjTk9Ufz3+gFZsVtEdaN
         utYp00hKj2SEn+KAr5jX4IXVKWsguQUJN6MuqLb6nmPKDY0/3bjS2rP261CSinKRxyjt
         9+3QGXWwN0ln+TlOWrZ7H8L0sv2CPpJxhblVQa2cTdvN0qcHKj0gZbwzu81hFxA1aH1G
         1VRAfisGCml0nd1k4jS8600li6/8SJkTb5RX9NFQbU6qeNV9HDmxEqH+NZJqimpQ3rEg
         R94w==
X-Gm-Message-State: APuU4Z/bvMtLsvgqAzXTaMXSeHhLe+tVDTZm+h4EEZr4syVtS2d0XZDq
	AeuZtWDckaZ4+Mr9SwEMmGIi0GymLQwlJJSucRsyIRubNnfcLpTKMzYwqpTlHZI8s/5DNQlEtJv
	Zs3mvV6ZdByFVrBir3GxAmSucpSI8b6WB5+UnxLMedfPojjgc2FO9lPQ0S5QoWgKi8twY
X-Gm-Gg: AZFdTZc1G5JoFJMVN7ygUqyPGAUT7ZSWpMLL4JpsBotlKZUPJhdTlIyTNShm9Q8uh4D
	w49382rL3dz4k5dbmxELSZvN7FRff2AP2F313zEksCNv1tCiPlHeQdtd3Zz/RVRd9K2ql6pKIRT
	zQ1hJeZz5nA8uoTa2iRaq+zysRHMIxFqqL84HyFzyv25JfX4t7KbcUAgLiAucHriskKULNBUm2U
	ts7WScji60af0lrcZb4+dKXDMEpxFmj57q8DlDpleRjWo+EB10xE+Smucv7gwMC7YoimnjqloTW
	vpOmmF8GvlDtT4EMzIyUQ8aS+ow6VyAcghTUB8nrqk1hDdHO0+ymDQBIK3HwKFqKpXWpN9jYecd
	DLTGX74dw4Bx/5YZeL7G4ztAoHTv8TB4JM6HKCRUgWmZe99GFFuI7PDEhPuFmCaOvHfAf2Cyb71
	Pl9pm9Xw9a7NzBsivqQrURMi909+uoYr63ar51
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784257011cf.67.1796209655821;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:55d:32ed:38c0 with SMTP id d75a77b69052e-55d76ac6dc1mr784256571cf.67.1796209655330;
        Wed, 02 Dec 2026 03:07:35 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm342719056d6.45.2026.12.02.03.07.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:07:34 -0800 (PST)
Message-ID: <6b9d0449-102c-4373-81eb-68abc87122d1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:07:25 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 16/23] arm64: dts: qcom: sm8750-qrd: Enable S5KJN1
 camera sensor
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-16-a07210023c55@oss.qualcomm.com>
 <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <bdcb6846-bda9-4993-ae2a-a70da669ffff@linaro.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfXx1BbAQcsafov
 2HUQ93uoDLLVr2yzBOLRh8oyXfYwd18Ub6N+zbensHhsQlNMuYbpF5vpdoauP9yc0cvOzQqBEl4
 McgmgON72MUAgnNBadW4HIyXGca3LRCikilGq1qROwf3hPe8RNFer4w6mn9LtocKYzacDLZn6nm
 zikPHXWCjvEZzWCBg7wEzsBQSVbGTNm/hwT0BdTDIyvll83U7SRtXkYihxuL/UBFXqnShtju0+e
 AVEqxOtf8x3gYw+MLDWBTor+F5iYSLpCmSXM6jsSRuaJ4yHhn5B4aM+4MwZ9rp9EILX5IGDQV4j
 1rNSJmDzdZbkImuyCJdmvCQ9afl6znFppxgccIVg6R5eMnCduQk5Kb5kXzgMQLBswW2NTYVYnCQ
 p4TQtdf7ST3ZpCW+ufjsm+owQtKdYsWZ7JFFavxO8GclN16XmUKn6nrkvmBWYifcHnmcBsAQa/e
 2evbaco9mUb2mXCkVuw==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b0ffbf8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Gt2iTHt2idzIfhRJ4fgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: vOPdDRY1DbdhnTw_uHhJeHALgTGHhtZG
X-Proofpoint-ORIG-GUID: vOPdDRY1DbdhnTw_uHhJeHALgTGHhtZG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfXzpXu5H/kvZ7q
 HCDXoJZmZcpirnbm8cQ8HTtuZNIReVHB089BdcHI6HOhrL1K5trt8TLAhEOSDee6L1+kB8TSXzt
 RR90SZAWYKp/LDeNNU9gqYH+HjaTs1c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_030738_311403_7D984E69 
X-CRM114-Status: GOOD (  16.62  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVmxhZGltaXIsCgpPbiAxMi8yLzIwMjYgNjo1NiBQTSwgVmxhZGltaXIgWmFwb2xza2l5IHdy
b3RlOgo+IE9uIDEyLzIvMjYgMTE6NTksIFdlbm1lbmcgTGl1IHdyb3RlOgo+PiBFbmFibGUgQ0FN
U1MsIENDSTEgYW5kIENTSVBIWTMgb24gdGhlIFNNODc1MCBRUkQgYm9hcmQuIFRoZSBTNUtKTjEK
Pj4gY2FtZXJhIHNlbnNvciBpcyBjb25uZWN0ZWQgdG8gQ0NJMSBJMkMgYnVzIDAsIHVzZXMgTUNM
SzMgYXQgMjQgTUh6IGFuZAo+PiBjb25uZWN0cyB0byBDU0lQSFkzIG92ZXIgYSA0LWxhbmUgRC1Q
SFkgbGluay4KPj4KPj4gUmV2aWV3ZWQtYnk6IFZsYWRpbWlyIFphcG9sc2tpeSA8dmxhZGltaXIu
emFwb2xza2l5QGxpbmFyby5vcmc+Cj4+IFJldmlld2VkLWJ5OiBCcnlhbiBPJ0Rvbm9naHVlIDxi
cnlhbi5vZG9ub2dodWVAbGluYXJvLm9yZz4KPj4gU2lnbmVkLW9mZi1ieTogV2VubWVuZyBMaXUg
PHdlbm1lbmcubGl1QG9zcy5xdWFsY29tbS5jb20+Cj4+IC0tLQo+PiDCoCBhcmNoL2FybTY0L2Jv
b3QvZHRzL3Fjb20vc204NzUwLXFyZC5kdHMgfCA3MSArKysrKysrKysrKysrKysrKysrKysrKyAK
Pj4gKysrKysrKysrKwo+PiDCoCAxIGZpbGUgY2hhbmdlZCwgNzEgaW5zZXJ0aW9ucygrKQo+Pgo+
PiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9xY29tL3NtODc1MC1xcmQuZHRzIGIv
YXJjaC9hcm02NC8gCj4+IGJvb3QvZHRzL3Fjb20vc204NzUwLXFyZC5kdHMKPj4gaW5kZXggCj4+
IDc1OTI3ZTFmN2I5YWIwMzE2NzgxYzY0ZGJjYzgyZDMzOTRjNDE0ZjYuLjAyMDY1MmUyYjg5MmU1
ZGZmYWY3OWJmZmExMzljMWY5OTcyNTZmN2QgMTAwNjQ0Cj4+IC0tLSBhL2FyY2gvYXJtNjQvYm9v
dC9kdHMvcWNvbS9zbTg3NTAtcXJkLmR0cwo+PiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fj
b20vc204NzUwLXFyZC5kdHMKPj4gQEAgLTcsNiArNyw3IEBACj4+IMKgICNpbmNsdWRlIDxkdC1i
aW5kaW5ncy9ncGlvL2dwaW8uaD4KPj4gwqAgI2luY2x1ZGUgPGR0LWJpbmRpbmdzL2xlZHMvY29t
bW9uLmg+Cj4+ICsjaW5jbHVkZSA8ZHQtYmluZGluZ3MvbWVkaWEvdmlkZW8taW50ZXJmYWNlcy5o
Pgo+PiDCoCAjaW5jbHVkZSA8ZHQtYmluZGluZ3MvcmVndWxhdG9yL3Fjb20scnBtaC1yZWd1bGF0
b3IuaD4KPj4gwqAgI2luY2x1ZGUgInNtODc1MC5kdHNpIgo+PiDCoCAjaW5jbHVkZSAicG04MDEw
LmR0c2kiCj4+IEBAIC04NTgsNiArODU5LDY5IEBAIHZyZWdfbDduXzNwMzogbGRvNyB7Cj4+IMKg
wqDCoMKgwqAgfTsKPj4gwqAgfTsKPj4gKyZjYW1zcyB7Cj4+ICvCoMKgwqAgc3RhdHVzID0gIm9r
YXkiOwo+PiArfTsKPj4gKwo+PiArJmNhbXNzX2NzaXBoeTNfaW5fcG9ydCB7Cj4+ICvCoMKgwqAg
Y2Ftc3NfY3NpcGh5M19pbl9lcDogZW5kcG9pbnQgewo+PiArwqDCoMKgwqDCoMKgwqAgZGF0YS1s
YW5lcyA9IDwxIDIgMyA0PjsKPj4gK8KgwqDCoMKgwqDCoMKgIHJlbW90ZS1lbmRwb2ludCA9IDwm
Y3NpcGh5M19vdXRfZXA+Owo+PiArwqDCoMKgIH07Cj4+ICt9Owo+PiArCj4+ICsmY2NpMSB7Cj4+
ICvCoMKgwqAgc3RhdHVzID0gIm9rYXkiOwo+PiArfTsKPj4gKwo+PiArJmNjaTFfaTJjMCB7Cj4+
ICvCoMKgwqAgY2FtZXJhQDU2IHsKPj4gK8KgwqDCoMKgwqDCoMKgIGNvbXBhdGlibGUgPSAic2Ft
c3VuZyxzNWtqbjEiOwo+PiArwqDCoMKgwqDCoMKgwqAgcmVnID0gPDB4NTY+Owo+PiArCj4+ICvC
oMKgwqDCoMKgwqDCoCByZXNldC1ncGlvcyA9IDwmdGxtbSAxMDkgR1BJT19BQ1RJVkVfTE9XPjsK
Pj4gK8KgwqDCoMKgwqDCoMKgIHBpbmN0cmwtMCA9IDwmY2FtX21jbGszX2RlZmF1bHQgJmNhbTNf
cmVzZXRfZGVmYXVsdD47Cj4+ICvCoMKgwqDCoMKgwqDCoCBwaW5jdHJsLW5hbWVzID0gImRlZmF1
bHQiOwo+PiArCj4+ICvCoMKgwqDCoMKgwqDCoCBjbG9ja3MgPSA8JmNhbWJpc3RtY2xrY2MgQ0FN
X0JJU1RfTUNMS19DQ19NQ0xLM19DTEs+Owo+PiArwqDCoMKgwqDCoMKgwqAgYXNzaWduZWQtY2xv
Y2tzID0gPCZjYW1iaXN0bWNsa2NjIENBTV9CSVNUX01DTEtfQ0NfTUNMSzNfQ0xLPjsKPj4gK8Kg
wqDCoMKgwqDCoMKgIGFzc2lnbmVkLWNsb2NrLXJhdGVzID0gPDI0MDAwMDAwPjsKPj4gKwo+PiAr
wqDCoMKgwqDCoMKgwqAgdmRkYS1zdXBwbHkgPSA8JnZyZWdfbDRtXzJwOD47Cj4+ICvCoMKgwqDC
oMKgwqDCoCB2ZGRkLXN1cHBseSA9IDwmdnJlZ19sMm1fMXAwNTY+Owo+PiArwqDCoMKgwqDCoMKg
wqAgdmRkaW8tc3VwcGx5ID0gPCZ2cmVnX2w1bV8xcDg+Owo+PiArCj4+ICvCoMKgwqDCoMKgwqDC
oCBwb3J0IHsKPj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAgczVram4xX291dF9lcDogZW5kcG9p
bnQgewo+PiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGRhdGEtbGFuZXMgPSA8MSAy
IDMgND47Cj4gCj4gRHJvcCAnZGF0YS1sYW5lcycgcHJvcGVydHksIHRoZSBzZW5zb3IgZG9lcyBu
b3Qgc3VwcG9ydCBhbnkgb3RoZXIgCj4gY29uZmlndXJhdGlvbi4KPiAKSSB3YW50ZWQgdG8ga2Vl
cCBpdCBmb3IgYmV0dGVyIGV4dGVuc2liaWxpdHksIGJ1dCBmb3Igbm93LCBJIHRoaW5rIGl0J3Mg
CmJldHRlciB0byByZW1vdmUgaXQuIFdpbGwgZG8gaXQuCgpUaGFua3MsCldlbm1lbmcKPj4gK8Kg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBsaW5rLWZyZXF1ZW5jaWVzID0gL2JpdHMvIDY0
IDw3MDAwMDAwMDA+Owo+PiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHJlbW90ZS1l
bmRwb2ludCA9IDwmY3NpcGh5M19pbl9lcD47Cj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIH07
Cj4+ICvCoMKgwqDCoMKgwqDCoCB9Owo+PiArwqDCoMKgIH07Cj4+ICt9Owo+PiArCj4+ICsmY3Np
cGh5MyB7Cj4+ICvCoMKgwqAgdmRkYS0wcDktc3VwcGx5ID0gPCZ2cmVnX2wxZl8wcDg4PjsKPj4g
K8KgwqDCoCB2ZGRhLTFwMi1zdXBwbHkgPSA8JnZyZWdfbDNnXzFwMj47Cj4+ICsKPj4gK8KgwqDC
oCBzdGF0dXMgPSAib2theSI7Cj4+ICt9Owo+PiArCj4+ICsmY3NpcGh5M19pbl9wb3J0IHsKPj4g
K8KgwqDCoCBjc2lwaHkzX2luX2VwOiBlbmRwb2ludCB7Cj4+ICvCoMKgwqDCoMKgwqDCoCBidXMt
dHlwZSA9IDxNRURJQV9CVVNfVFlQRV9DU0kyX0RQSFk+Owo+PiArwqDCoMKgwqDCoMKgwqAgZGF0
YS1sYW5lcyA9IDwxIDIgMyA0PjsKPj4gK8KgwqDCoMKgwqDCoMKgIHJlbW90ZS1lbmRwb2ludCA9
IDwmczVram4xX291dF9lcD47Cj4+ICvCoMKgwqAgfTsKPj4gK307Cj4+ICsKPj4gKyZjc2lwaHkz
X291dF9wb3J0IHsKPj4gK8KgwqDCoCBjc2lwaHkzX291dF9lcDogZW5kcG9pbnQgewo+PiArwqDC
oMKgwqDCoMKgwqAgcmVtb3RlLWVuZHBvaW50ID0gPCZjYW1zc19jc2lwaHkzX2luX2VwPjsKPj4g
K8KgwqDCoCB9Owo+PiArfTsKPj4gKwo+PiDCoCAmZ3B1IHsKPj4gwqDCoMKgwqDCoCBzdGF0dXMg
PSAib2theSI7Cj4+IMKgIH07Cj4+IEBAIC0xMDgxLDYgKzExNDUsMTMgQEAgJnRsbW0gewo+PiDC
oMKgwqDCoMKgIC8qIHJlc2VydmVkIGZvciBzZWN1cmUgd29ybGQgKi8KPj4gwqDCoMKgwqDCoCBn
cGlvLXJlc2VydmVkLXJhbmdlcyA9IDwzNiA0PiwgPDc0IDE+Owo+PiArwqDCoMKgIGNhbTNfcmVz
ZXRfZGVmYXVsdDogY2FtMy1yZXNldC1kZWZhdWx0LXN0YXRlIHsKPj4gK8KgwqDCoMKgwqDCoMKg
IHBpbnMgPSAiZ3BpbzEwOSI7Cj4+ICvCoMKgwqDCoMKgwqDCoCBmdW5jdGlvbiA9ICJncGlvIjsK
Pj4gK8KgwqDCoMKgwqDCoMKgIGRyaXZlLXN0cmVuZ3RoID0gPDI+Owo+PiArwqDCoMKgwqDCoMKg
wqAgYmlhcy1kaXNhYmxlOwo+PiArwqDCoMKgIH07Cj4+ICsKPj4gwqDCoMKgwqDCoCBzZGMyX2Nh
cmRfZGV0X246IHNkLWNhcmQtZGV0LW4tc3RhdGUgewo+PiDCoMKgwqDCoMKgwqDCoMKgwqAgcGlu
cyA9ICJncGlvNTUiOwo+PiDCoMKgwqDCoMKgwqDCoMKgwqAgZnVuY3Rpb24gPSAiZ3BpbyI7Cj4+
Cj4gCgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
cGh5Cg==
