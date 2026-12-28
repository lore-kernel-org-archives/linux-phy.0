Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03309606A682
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 19:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nmSW34bX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jA8w5iw4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZFBPvdbA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mXGSjiQ1mBHc3I8E5H6Z6VJN+jUnrifknC9u2NFtVbU=; b=nmSW34bXH3mqw5UnD/uFhM45OC
	dttwl38XQ1tKBUB5temE+qToju+8/ZxH9GsVKv7fTAbjdJpb9WVL9ARgRHFmuvwhVCExwh/5wdlSI
	q0Hq10uoBbJLtNYXM/RfV/fDfrMFZLBEY7F93twrqBB7i4fCs2+9nTasVB435hCxjzSoTW5dF1fXN
	unvg4x2Yqr/s6XhgpuH0uhdPe/L2HpssGnzA0xCKYE3Cbbha5aIsJvk2kiXrsgTlJACJh35JbYKQw
	wc1FYXduxNgtbVW7blToSp0eBcB8EarN8aD6QbVda6l5O4YS2r0pUNSUQLj1K3ljkc3gAc4VXAkcG
	lPh21ClA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGis-00000002nM8-2RUF;
	Mon, 28 Dec 2026 19:49:34 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGip-00000002nLm-1Zcb
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 19:49:33 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSIULGG453476
	for <linux-phy@lists.infradead.org>; Mon, 28 Dec 2026 19:49:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W5MfWjxQZqOKx7GBwajB+8Mfo92KYCMkiL6yFS6SyZo=; b=jA8w5iw4+G/vh3Su
	/WFcet//ogoSnQaawL2rIGu10/DkDsAvVrhVQsYIg8whliMrq/H5NWEjJntQP2CK
	/UqwMqveS1mGCSL5yeykq/eLaw0988q+JxPsmmyVLMbKBJoBwLUXbkDRMBhCeBjg
	3Us4p7k7qZpDFbdELlX6XU7wxs7vI6rZlKquzW6cDOYa1hOhQpzMICp+J7cZYAVz
	IS9Eu84OedHVEYnW4ZjDpp9TzQGCaiGPWixuKx0hM/auG3LFw1wfO0gczrfYiW0j
	sAMOmgVMV8u+/RVePyRatmQXq67CJMZeQmfjNXf2/troeCzswsQUv907ZylPVKHJ
	rDKdsw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3s85xp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 28 Dec 2026 19:49:29 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94d50bd21f9so1053208985a.1
        for <linux-phy@lists.infradead.org>; Mon, 28 Dec 2026 11:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798487368; x=1799092168; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W5MfWjxQZqOKx7GBwajB+8Mfo92KYCMkiL6yFS6SyZo=;
        b=ZFBPvdbAx1iyiIr7eAzcrWPIV3ljlHHZvF9h7tMtY8Be0bH1vyl6uPUyLJ1/gYcm/e
         Orqo+3VPlHyUUuBS7Q57l88i/wY9+i5CH6U4uawG2SEM5feeaHM9nQ2fm2uqOgl4V75Y
         5Va9gRsuYkuhRMCKMRYRSwaUAZieDxasgksSv2H0hQRaYsvJuKt96Un+Qs9OsPPMRvjr
         Es/Ket5hyNo6KD/Xh/dTQ5sNvUhMGcKojVrvfy4+iSbKPcZiscmOAUvxDtkQxmcoIWPS
         H7ssEkdFNYznWJlAaz6pfkK5NN28ElUKFkJ2CpBX+UyUjHKPxADcCouUGQ+3rZZciXpP
         bqLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487368; x=1799092168;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W5MfWjxQZqOKx7GBwajB+8Mfo92KYCMkiL6yFS6SyZo=;
        b=SCDcC8kSRyqCO/RqtgcaoyYYRWHOJJfUa/1aKhjRd98xvurQa1YTUhJWLbf/7XMzgk
         aDmfQC05V/xHAzYw014dClruBtBJvRjqQVfBkqQ4kGU4gQyhOh2FaThZ1+81cEqEE2C0
         IVs8XFV/nWhAWL9VxX1tG0GkumF40WYHz50zmfZ3lTL1PYllU3JMUBHTIgy/isZZyyft
         x4/P2NlpCUSQ04Kxf4a8/qkxps9C7S49sFFp0S9OKHVfYYV277xJP9LPgicQAz/oTxwg
         LYja9Meb2Kkt2huVZarw45E3SUT36JdQmcXWUrk5V2IR7+JWc86caxE6WWtVpFkWXeDi
         t/0A==
X-Forwarded-Encrypted: i=1; AL+hErEBLuQTBP45gCyl0WFhDZ0Q8U7O74S1rpC4/vQfC4bB3Eor3cafaYMk8gAiqsK8EkIvqIRg1B1EEU8=@lists.infradead.org
X-Gm-Message-State: AB4q+uEe6GqjtTMJ1sbNvwIh5NdfF/6/EPy3TiNk5KWyqNPC6kgbejZy
	eNP1viKQxN8WRZbQRlxMOLlrfBSN7xr7FGG5JPikkeVJ+XPSRJqVj11abfPEXpoV+fcyQrc4JhT
	miG29dg3qhvQXwMGTy6gID8eZEJGUjNmblDLkDX0ubnnRqDUAw4TTWWlpr99cYhzoFTTA
X-Gm-Gg: AZFdTZdfK9H3MqxgiT6DtMQobpZYdWYQ7g8qVp/R7hadp5YEG51CtOZgcNrbbRxF9X2
	+PD7gbBEA4V0ChzLhbtD1Y3yW1Jok0pFFMKC+WuLDed7WcpADIhycHET/XI2GVbSAwvRb+ZaQJZ
	oLL9vZW6kPK/3TiTa7v7awVmO/VdQEGHNLG2b3slerPJKK2G/SOz3+gIJjCy8JJhHspzc2zwnUz
	LOLCCUkAP0m2O5XKGhZTqORjl071KLsEHrQzHuZBgNkmrsbcJj50QjFbJLSquShzTVLs3a40hME
	01SS07TOLvcmPJ5S9qFQ7ws+V4Q/ZVdSTuRnV5PJ3rwsGdAWE6okrucJ7al9O/icIs1Vsm2MMeV
	UnZEFBZIAJMkVEubAKEXOVjfDQSV6aG0Z5Z86HXczRdGvKQMnDlbg85B442nS6csdGmFt3Z6dff
	OBCsKMv45IKHPhQDgVp6X+GhhVGRSGKvAK76eMWMCvDVU5gmCN684BnaBSkW3nBPzlqLaX9qbnQ
	c6RsK0=
X-Received: by 2002:a05:620a:458f:b0:949:70ec:7e8e with SMTP id af79cd13be357-9562cab56d8mr3772466185a.54.1798487368563;
        Mon, 28 Dec 2026 11:49:28 -0800 (PST)
X-Received: by 2002:a05:620a:458f:b0:949:70ec:7e8e with SMTP id af79cd13be357-9562cab56d8mr3772462385a.54.1798487368088;
        Mon, 28 Dec 2026 11:49:28 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm231355045e9.3.2026.12.28.11.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:49:27 -0800 (PST)
Date: Mon, 28 Dec 2026 20:49:24 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 0/2] phy: qcom: edp: Update v8 programming sequence
Message-ID: <azK9RFqQBI94wj5n@tern>
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3NyBTYWx0ZWRfX+DfCV7itm0X9
 X+a2oYUfAzpiGfKZBuEW+/hahirj8Xr5TJFXUoYF7hSr/99tMJneSXb0A35kDbihek//1fsx0fh
 861GSNo+zLAPXwq0sJ/iYd0iYfChWJs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3NyBTYWx0ZWRfX1MecvtRhlA6A
 XlZ66Rvb7YTD6TvbQ41tE8JBRVVzaXNg0fjCW5DzUvWJ+QXPXQPX+1M52xS6oF5flVd6r7IadCd
 B9T30j5SD4dbhxIw5Lx/Jr90LVHvNR5SoSmw8CC1tfEB78RW2WdweRCfR7Qa3pPopWpi6bjcpxX
 llQgquCjoyBMEyFmFqTdNcglxVn8CcntsRrzlpF7lZhmu3R3l8FVRg8rMFEm20DaPGmBscyLjSA
 f+BpIp1CoSR1BviHCcOioxDHT3tNt+oz8STU7O09JTeMPrRE+7Qh0yfaAaxqKL+NKUyLaLSDNcE
 fhClu1d3UCDzGVfF2/MlnVuIpRxibW7QHf4wPbupUwGS2aHagmv7YB6C6BKRd5e/HS343ZHJMPI
 09FN/AY/2yOf3/2f3rIoTOgREylFoq0TmsRDfDu8DmMLclhQhUzYFqV3CJh/sDfciNaHixmXciV
 6NzPNiD3e/hU6A96DJw==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b32bd49 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ASwiW6oGDA8ygWZ01ygA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: Dgp2pa4EgQvjGU6u-2JLKR8bPPTqTJno
X-Proofpoint-ORIG-GUID: Dgp2pa4EgQvjGU6u-2JLKR8bPPTqTJno
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1011 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280077
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_114931_442365_BEFE669C 
X-CRM114-Status: GOOD (  10.69  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMDcsIDIwMjYgYXQgMDE6NTc6MjVQTSAtMDYwMCwgQmpvcm4gQW5kZXJzc29u
IHdyb3RlOgo+IFRoZSBwcm9ncmFtbWluZyBzZXF1ZW5jZXMgaW50cm9kdWNlZCBmb3IgdjggZG9l
c24ndCB3b3JrIG90aGVyIHRoYW4gZm9yCj4gNC1sYW5lIDguMUdicHMuIEZvciAyLWxhbmUgNS40
R2JwcyBsaW5rIHRyYWluaW5nIGZhaWxzIGFuZCBmb3IgMi43IGFuZAo+IDEuNjJHYnBzIFBMTCBs
b2NrIGlzbid0IHJlYWNoZWQuCgpJIHNlZSB0aGlzIG9uIGFuIEFTVVMgWmVuYm9vayBBMTQgKFVY
MzQwN05BKSwgd2hvc2UgaW50ZXJuYWwgcGFuZWwgcnVucwphdCAyIGxhbmVzLCA1LjQgR2Jwcy4g
V2l0aCBEZWJpYW4ncyA3LjQga2VybmVsLCBsaW5rIHRyYWluaW5nIGZhaWxzLCBhClBIWSBwb3dl
ci1vbiB0aW1lcyBvdXQgKC0xMTApLCBhbmQgdGhlIHBhbmVsIHN0YXlzIGJsYWNrLgoKV2l0aCBi
b3RoIHBhdGNoZXMgYXBwbGllZCB0byBwaHktcWNvbS1lZHAgb24gdGhhdCBzYW1lIGtlcm5lbCwg
dGhlIHBhbmVsCndvcmtzIGZyb20gdGhlIGluaXRyYW1mcyBvbndhcmRzICgxIGJvb3Qgc28gZmFy
KS4gSSBoYXZlbid0IHRlc3RlZApzdXNwZW5kL3Jlc3VtZS4KClRlc3RlZC1ieTogTG/Dr2MgTWlu
aWVyIDxsb2ljLm1pbmllckBvc3MucXVhbGNvbW0uY29tPiAjIEFTVVMgWmVuYm9vayBBMTQgKFVY
MzQwN05BKQoKQXMgdGhpcyBsZWF2ZXMgdGhlIHBhbmVsIHVudXNhYmxlIG9uIDcuNCwgY291bGQg
dGhlIHNlcmllcyBiZSBxdWV1ZWQgYXMgYQpmaXggZm9yIHN0YWJsZT8KClRoYW5rcywKLSBMb8Ov
YwoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5
Cg==
