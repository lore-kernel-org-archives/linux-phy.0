Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758B1606A339
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 02:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JoekSQme;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idCKCoqh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c3y+zDTA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OlBdpKKGPKXpeId2lpx0fMLEnKXEu4ED3xR+D0ubLJ8=; b=JoekSQmeHIoeIfCS6sWslexR7r
	UQtOyEc9aQqcu8QWia21HZ5T1wPQDimzi48xrOI9TRhJj1XI2vTB1PcZVds+PDrvumgy7b2rlkOBw
	WnXU0gO/nonMW6XKpRdTbwhSOFYQgHsRjAm0gOIFRDqwKlAwOasKWCf+cxStPnmXg7ReIoWKpCiv9
	abNSt1/KlU+aoC7ZDplolvrQQGSDF5eRen58LwGVC1tbAey01qq+//gpOXz0Vi+E5X+nSYholnTao
	ZZKcuXftGpt9fxY1Uy8MJINeMu136SnPdknfGC+6g0nbqHcbf/1ZgO0lN/gyIEX0fcdYPvd/wZpV9
	R9a8xGlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwe8-0000000DFHU-0Uhl;
	Thu, 03 Dec 2026 02:34:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwe4-0000000DFGW-32vq
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 02:34:06 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B305xja3160915
	for <linux-phy@lists.infradead.org>; Thu, 3 Dec 2026 02:34:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KR46BJ2LATi9k4LLTFv4NJvFX9dIhV6a0amZccPTAHo=; b=idCKCoqhZFLVSvmW
	o/0fvqa4UCmqWDAFuIuhZYngNUdLb7cLXH2v4bQGvprJ5G9Sx7OVZuvkozoT9cQw
	ntgThG7lCAhAVxJ31EOQqZlLd7Xu5C0T5Krs1DHJ6da4jRMZ8+LPVg9rjBAXR6tu
	W9WzJkXm9vSGHVMEl64DDXqqIwPKR2RMQDzR85cVkWQ/bdiA0w7dRz4FPVZmj81w
	cMgo8DHLnTQnzfHsnBXyyuQ2f5c/BVoBr7F7IurcFov8ECO1mncC1TiWSPcOxE35
	XXEdMZYATQoneP2eEziwKmvtph0BBNctECRrfxXyPfTtsZUyzKPBiaX1R+KuH9m+
	ewnYwg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq3a8c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 02:34:04 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536778a8137so244705001cf.2
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 18:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796265243; x=1796870043; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KR46BJ2LATi9k4LLTFv4NJvFX9dIhV6a0amZccPTAHo=;
        b=c3y+zDTA3IbY/Rv+5ejBWxHPvX6lYsicrJrGu2w+ztxcGdf620SndtMyvb9/jGzrjn
         DZsNQda2fKaTsDfxQTYZ975lsLVRhtvoki5uztUuHtpfQM3U7ilcetMaRQQABzBoABGV
         VtGHd9XWCMjxFUPix4qH+6GKUo8Kk+rhIPMTEKeHxn41NZV7bSbop42Q5ZEAtzE8130G
         Aq6JV2cZJl29I3VjyGf6wLlxe0ZEmZgqa6BlvXJwO0G7cI0lzoxj5Ct1xPIZVhO6JeTh
         Rq4hpgw42N/uUmNprIXLxmL8RQsEanYjPoswF4T2hQKls+Oa8GngnjZFmAGKB343lkg7
         IGSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265243; x=1796870043;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KR46BJ2LATi9k4LLTFv4NJvFX9dIhV6a0amZccPTAHo=;
        b=ze2yGA9fBSFo5TxWSlFsx4Y8AXsuZClmOVTIpDfDjiaUrRS47hbAJWkY0FrTBhx5Eo
         lcPX8EL/iPQzvcNWx6pX9RxF3A2dtEfOaoEPfUu66aNZmPrn6pJOrGQkk2MxV0EDdvWn
         QjFo0Bdl+Cdz/DljQ7SWbKJeTllppYp+H1xnxXy78RIdi0DWAVQQ7lBEbZhhljmhWy6S
         h704drO/eZvRDSJ+W0YrGeqXIkNKIC7mth3zJYs73b7LChH7z9IJN+xP8r09YpFIUOtk
         iF/sPk7ASInmPunMzYX9tnhEvjVRwW1gtcQFin6dSVRmyV70SVq4yignIPHcZjn2S18z
         WDHA==
X-Gm-Message-State: APuU4Z8Ym8f0e0P6ijeq5EIzJDSNbcnoU0YeZpVfxTT9mjmiapZDLIQz
	tlx5WL4gymd70Omx6OfKmF42dCW/QGD+k4J1rqNKW1xkPJGJR1R1g4jBNftPfPkFafa4dOCyWcG
	uAv/k6PtqXdCJ/Ke/4TB7Y+4mH2C5jjHXK9TIkpXDNik2ty9eVmLZkdw9QByimqVyySwu
X-Gm-Gg: AZFdTZdbOgV26c4cBoTng+eI2zAaBv14pNg4nl5cupiRWqBswNiJPnyxPYwExcLH5Bt
	wp/YXZeR9mkAkxNN/e3UfWZN7S2sbG21FfUQtA8l8Qq6U2/LIXvTkJipx18sT6w/V6wSjBMLiwc
	cLM4Rm0RcdbtY8sR3sbn6nK+80ZMoC54Jipc/bjKJ3IkewjKVrqehn1Ub7LlgUFNIxZNpd8TFl4
	E498VjggiiksYhdUBnBnn7fBwTOtcM+vk+5Z3UEnzD20fwWGz84+WX9OspmIkI6TL05CkUBzXRF
	J2mWrIbS0V73VEm87IF/s1eOi9/DpVoY/ZeNBEthcwn9ZIh3soT2cFum/d2iBnz1rHsVlr80OjQ
	7LDg+8dn/7mwbRJcg00OexghG9zJPQdQ0kj1fynn9Fmwtoy2rKOGFHzjx9uPm6mkQqWU21aV148
	uYDxKCIzdoQR21aCy/HHfe8WioIfDLK9eV9H4=
X-Received: by 2002:ac8:5a53:0:b0:533:8f29:e5fd with SMTP id d75a77b69052e-55d769e8b63mr861711031cf.18.1796265243054;
        Wed, 02 Dec 2026 18:34:03 -0800 (PST)
X-Received: by 2002:ac8:5a53:0:b0:533:8f29:e5fd with SMTP id d75a77b69052e-55d769e8b63mr861710701cf.18.1796265242595;
        Wed, 02 Dec 2026 18:34:02 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8absm345517221cf.27.2026.12.02.18.33.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 18:34:02 -0800 (PST)
Message-ID: <167d7377-a48e-4c57-a691-1d8877157b5b@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:33:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 23/23] arm64: dts: qcom: eliza-evk-imx577-camera: Add
 DT overlay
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
 <20261202-add-support-for-camss-on-sm8750-v8-23-a07210023c55@oss.qualcomm.com>
 <c1c0664f-b917-4c7c-9aa4-7e5b19f93c0b@linaro.org>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <c1c0664f-b917-4c7c-9aa4-7e5b19f93c0b@linaro.org>
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10d51c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=0nUv2WJllfG3Lt9oZs0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwOSBTYWx0ZWRfX/9UyMgZL1eR8
 SWP8DmBackMPfGmgW5w+BfEyKQtNLHZ0B1HWDGzYN9bdmdx9kR8TE7EvczWuliZZZhPzd84qVXw
 X19MstIMG413KKxgjY4nhDTaiq60PHw=
X-Proofpoint-ORIG-GUID: jYPHlyhLq-7wya8OHqrynAf1GkQ1OLNX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwOSBTYWx0ZWRfX/a1cVvLboEcJ
 y7D4cr6y776W/dLCdUtJxUQqxjCbFlOZ42HNLYJ8m/a9A7KMBcD06g4XuhDck8p72DTbdWtvjd0
 Q2OnYK8Y4jiSSAkIb4zpjYmmhZ0ol0m3WfWByXdGBbXPZQmWvT63ei12y+DrXJE4OUZBVAb8RbY
 diE94tkEo2pJAyhcB2rFN41O8D7fnYr5ey4VYy0Xln3QURpIuAjyWWFV2+jGYrLllUNJQNFClDe
 KZpXMlypjE2lmviIUJb3bcvVVN2HsJ1y7yU7CjJN477Blit0jd9Ds3Zl3IRltGwGSTObFrG1Xww
 IfvSoG+wQN56PKulik8QD2/nYegwZMJINuogqHKzrBCrm00ralW4aZ1ur7/7+UaxtZh+tU8lBRZ
 81/keF81ANLuvgedK1yejwslM/k1G3FhgPMX3KChg2a8leWTfe5/ZdgGLVJ7lvhqy+JR4vSPQZv
 lcXqa3vU+jmlH+NpnDA==
X-Proofpoint-GUID: jYPHlyhLq-7wya8OHqrynAf1GkQ1OLNX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030009
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_183404_774887_F14E3AFC 
X-CRM114-Status: GOOD (  19.10  )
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

CgpPbiAxMi8yLzIwMjYgNzoyNCBQTSwgVmxhZGltaXIgWmFwb2xza2l5IHdyb3RlOgo+IE9uIDEy
LzIvMjYgMTE6NTksIFdlbm1lbmcgTGl1IHdyb3RlOgo+PiBBZGQgYW4gb3ZlcmxheSBmb3Igb3B0
aW9uYWwgSU1YNTc3IGludGVncmF0aW9uIG9uIHRoZSBFbGl6YSBDUVMgRVZLLAo+PiBzaGFyZWQg
YnkgdGhlIGVNTUMgYW5kIFVGUyB2YXJpYW50cy4gVGhlIHNlbnNvciBpcyBvbiBDQ0kwIEkyQyBi
dXMgMCwKPj4gdXNlcyBNQ0xLMCB3aXRoIGl0cyByZXNldCBvbiBHUElPOCBhbmQgY29ubmVjdHMg
dG8gQ1NJUEhZMCBvdmVyIENTSS0yLgo+PiBUaGUgb3ZlcmxheSBlbmFibGVzIENBTVNTLCBDU0lQ
SFkwIGFuZCBDQ0kwLgo+Pgo+PiBSZXZpZXdlZC1ieTogVmxhZGltaXIgWmFwb2xza2l5IDx2bGFk
aW1pci56YXBvbHNraXlAbGluYXJvLm9yZz4KPj4gU2lnbmVkLW9mZi1ieTogV2VubWVuZyBMaXUg
PHdlbm1lbmcubGl1QG9zcy5xdWFsY29tbS5jb20+Cj4+IC0tLQo+PiDCoCBhcmNoL2FybTY0L2Jv
b3QvZHRzL3Fjb20vTWFrZWZpbGXCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzC
oCA0ICsrCj4+IMKgIC4uLi9ib290L2R0cy9xY29tL2VsaXphLWV2ay1pbXg1NzctY2FtZXJhLmR0
c2/CoMKgwqDCoCB8IDg0ICsrKysrKysrKysrKyAKPj4gKysrKysrKysrKwo+PiDCoCAyIGZpbGVz
IGNoYW5nZWQsIDg4IGluc2VydGlvbnMoKykKPj4KPj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQv
Ym9vdC9kdHMvcWNvbS9NYWtlZmlsZSBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvIAo+PiBxY29tL01h
a2VmaWxlCj4+IGluZGV4IAo+PiAxOTMxMDg3OTM0OWQwZDkyOTJiZDQ4ZTVkYTU0ZDk5MzhlYzky
ZGViLi5lNTBjMDFjNjZlNTg2NGJhNjMzZjM0Y2NmZTZhOTQxMjgyYjU1YTMyIDEwMDY0NAo+PiAt
LS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL3Fjb20vTWFrZWZpbGUKPj4gKysrIGIvYXJjaC9hcm02
NC9ib290L2R0cy9xY29tL01ha2VmaWxlCj4+IEBAIC0xNiw2ICsxNiwxMCBAQCBkdGItJChDT05G
SUdfQVJDSF9RQ09NKcKgwqDCoCArPSBhcHE4MDk2c2ctZGI4MjBjLmR0Ygo+PiDCoCBkdGItJChD
T05GSUdfQVJDSF9RQ09NKcKgwqDCoCArPSBhcHE4MDk2LWlmYzY2NDAuZHRiCj4+IMKgIGR0Yi0k
KENPTkZJR19BUkNIX1FDT00pwqDCoMKgICs9IGVsaXphLWNxcy1ldmstZW1tYy5kdGIKPj4gwqAg
ZHRiLSQoQ09ORklHX0FSQ0hfUUNPTSnCoMKgwqAgKz0gZWxpemEtY3FzLWV2ay11ZnMuZHRiCj4+
ICtlbGl6YS1jcXMtZXZrLWVtbWMtaW14NTc3LWNhbWVyYS1kdGJzIDo9IGVsaXphLWNxcy1ldmst
ZW1tYy5kdGIgCj4+IGVsaXphLWV2ay1pbXg1NzctY2FtZXJhLmR0Ym8KPj4gK2VsaXphLWNxcy1l
dmstdWZzLWlteDU3Ny1jYW1lcmEtZHRicyA6PSBlbGl6YS1jcXMtZXZrLXVmcy5kdGIgZWxpemEt
IAo+PiBldmstaW14NTc3LWNhbWVyYS5kdGJvCj4+ICtkdGItJChDT05GSUdfQVJDSF9RQ09NKcKg
wqDCoCArPSBlbGl6YS1jcXMtZXZrLWVtbWMtaW14NTc3LWNhbWVyYS5kdGIKPj4gK2R0Yi0kKENP
TkZJR19BUkNIX1FDT00pwqDCoMKgICs9IGVsaXphLWNxcy1ldmstdWZzLWlteDU3Ny1jYW1lcmEu
ZHRiCj4+IMKgIGR0Yi0kKENPTkZJR19BUkNIX1FDT00pwqDCoMKgICs9IGVsaXphLW10cC5kdGIK
Pj4gwqAgZHRiLSQoQ09ORklHX0FSQ0hfUUNPTSnCoMKgwqAgKz0gZWxpemEtbm90aGluZy1mcm9n
Z2VycHJvLmR0Ygo+PiDCoCBkdGItJChDT05GSUdfQVJDSF9RQ09NKcKgwqDCoCArPSBnbHltdXIt
YXN1cy1hc2NlbnQtcW4xMC5kdGIKPj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMv
cWNvbS9lbGl6YS1ldmstaW14NTc3LWNhbWVyYS5kdHNvIGIvIAo+PiBhcmNoL2FybTY0L2Jvb3Qv
ZHRzL3Fjb20vZWxpemEtZXZrLWlteDU3Ny1jYW1lcmEuZHRzbwo+PiBuZXcgZmlsZSBtb2RlIDEw
MDY0NAo+PiBpbmRleCAKPj4gMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MC4uNmY2NmZkMGI2ODQxNDU0OGU0YjJhOWE0YmNhZjk3MjU3MzY4ZDdjMgo+PiAtLS0gL2Rldi9u
dWxsCj4+ICsrKyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvcWNvbS9lbGl6YS1ldmstaW14NTc3LWNh
bWVyYS5kdHNvCj4+IEBAIC0wLDAgKzEsODQgQEAKPj4gKy8vIFNQRFgtTGljZW5zZS1JZGVudGlm
aWVyOiBCU0QtMy1DbGF1c2UKPj4gKy8qCj4+ICsgKiBDb3B5cmlnaHQgKGMpIFF1YWxjb21tIFRl
Y2hub2xvZ2llcywgSW5jLiBhbmQvb3IgaXRzIHN1YnNpZGlhcmllcy4KPj4gKyAqLwo+PiArCj4+
ICsvZHRzLXYxLzsKPj4gKy9wbHVnaW4vOwo+PiArCj4+ICsjaW5jbHVkZSA8ZHQtYmluZGluZ3Mv
Y2xvY2svcWNvbSxlbGl6YS1jYW1iaXN0bWNsa2NjLmg+Cj4+ICsjaW5jbHVkZSA8ZHQtYmluZGlu
Z3MvZ3Bpby9ncGlvLmg+Cj4+ICsjaW5jbHVkZSA8ZHQtYmluZGluZ3MvbWVkaWEvdmlkZW8taW50
ZXJmYWNlcy5oPgo+PiArCj4+ICsmY2Ftc3Mgewo+PiArwqDCoMKgIHN0YXR1cyA9ICJva2F5IjsK
Pj4gK307Cj4+ICsKPj4gKyZjYW1zc19jc2lwaHkwX2luX3BvcnQgewo+PiArwqDCoMKgIGNhbXNz
X2NzaXBoeTBfaW5fZXA6IGVuZHBvaW50IHsKPj4gK8KgwqDCoMKgwqDCoMKgIGRhdGEtbGFuZXMg
PSA8MSAyIDMgND47Cj4+ICvCoMKgwqDCoMKgwqDCoCByZW1vdGUtZW5kcG9pbnQgPSA8JmNzaXBo
eTBfb3V0X2VwPjsKPj4gK8KgwqDCoCB9Owo+PiArfTsKPj4gKwo+PiArJmNjaTAgewo+PiArwqDC
oMKgIHN0YXR1cyA9ICJva2F5IjsKPj4gK307Cj4+ICsKPj4gKyZjY2kwX2kyYzAgewo+PiArwqDC
oMKgICNhZGRyZXNzLWNlbGxzID0gPDE+Owo+PiArwqDCoMKgICNzaXplLWNlbGxzID0gPDA+Owo+
PiArCj4+ICvCoMKgwqAgY2FtZXJhQDFhIHsKPj4gK8KgwqDCoMKgwqDCoMKgIGNvbXBhdGlibGUg
PSAic29ueSxpbXg1NzciOwo+PiArwqDCoMKgwqDCoMKgwqAgcmVnID0gPDB4MWE+Owo+PiArCj4+
ICvCoMKgwqDCoMKgwqDCoCByZXNldC1ncGlvcyA9IDwmdGxtbSA4IEdQSU9fQUNUSVZFX0xPVz47
Cj4+ICvCoMKgwqDCoMKgwqDCoCBwaW5jdHJsLTAgPSA8JmNhbV9tY2xrMF9kZWZhdWx0ICZjYW0w
X3Jlc2V0X2RlZmF1bHQ+Owo+PiArwqDCoMKgwqDCoMKgwqAgcGluY3RybC1uYW1lcyA9ICJkZWZh
dWx0IjsKPj4gKwo+PiArwqDCoMKgwqDCoMKgwqAgY2xvY2tzID0gPCZjYW1iaXN0bWNsa2NjIENB
TV9CSVNUX01DTEtfQ0NfTUNMSzBfQ0xLPjsKPj4gK8KgwqDCoMKgwqDCoMKgIGFzc2lnbmVkLWNs
b2NrcyA9IDwmY2FtYmlzdG1jbGtjYyBDQU1fQklTVF9NQ0xLX0NDX01DTEswX0NMSz47Cj4+ICvC
oMKgwqDCoMKgwqDCoCBhc3NpZ25lZC1jbG9jay1yYXRlcyA9IDwyNDAwMDAwMD47Cj4+ICsKPj4g
K8KgwqDCoMKgwqDCoMKgIGRvdmRkLXN1cHBseSA9IDwmdnJlZ19sN2I+Owo+PiArCj4+ICvCoMKg
wqDCoMKgwqDCoCBwb3J0IHsKPj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAgaW14NTc3X291dF9l
cDogZW5kcG9pbnQgewo+PiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGRhdGEtbGFu
ZXMgPSA8MSAyIDMgND47Cj4gCj4gRm9yIGluc3RhbmNlIG5vdGUgdGhlIGRpZmZlcmVuY2UsIGhl
cmUgdGhlICdkYXRhLWxhbmVzJyBwcm9wZXJ0eSBpcwo+IGp1c3RpZmllZCwgYmVjYXVzZSB0aGUg
c2Vuc29yIHN1cHBvcnRzIGFub3RoZXIgb3B0aW9uIG9mIDItbGFuZSBpbnRlcmZhY2UuCj4gCj4g
QW5kIGV2ZW4gaGVyZSBpdCBtYXkgYmUgcmVtb3ZlZCwgaWYgdGhlcmUgaXMgYSBtYXRjaCB3aXRo
IGEgc2VsZWN0ZWQKPiAiZGVmYXVsdCIgaGFyZHdhcmUgY29uZmlndXJhdGlvbiwgdGhvdWdoIEkg
ZGlkbid0IGNoZWNrIHRoZSAueWFtbCwKPiBpZiBpdCBpcyB0aGUgY2FzZSBvciBub3QuCj4gCgpU
aGUgSU1YNTc3IGRyaXZlciBjdXJyZW50bHkgb25seSBzdXBwb3J0cyA0IGxhbmVzIGFuZCBjaGVj
a3MgdGhlIERUIGxhbmUgCmNvbmZpZ3VyYXRpb24gYWNjb3JkaW5nbHkuIFRoZXJlZm9yZSwgdGhp
cyBpcyByZXF1aXJlZC4KClRoYW5rcywKV2VubWVuZwoKPj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCBsaW5rLWZyZXF1ZW5jaWVzID0gL2JpdHMvIDY0IDw2MDAwMDAwMDA+Owo+PiAr
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHJlbW90ZS1lbmRwb2ludCA9IDwmY3NpcGh5
MF9pbl9lcD47Cj4+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIH07Cj4+ICvCoMKgwqDCoMKgwqDC
oCB9Owo+PiArwqDCoMKgIH07Cj4+ICt9Owo+IAoKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0
CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
