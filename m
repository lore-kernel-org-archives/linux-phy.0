Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62ABA606A6A2
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rSdtTVi0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsgQ4lkg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QVVmOjrp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/0177O/7Kg5cYWWuOT2EUUSCR5zLqXA9wHKZWn/WCGw=; b=rSdtTVi025i29LO3iBanZqi8kJ
	wwexwNqFJETIr2ncbJtiPL4NL1btHgOX2twDOI9kcK1qfdCgbFW/1ZdG4CWif3CrSNrdamSqCC7+4
	KPaX81DTpgugzWLxRpvCz04QvA46B2Eb/UWV0Eyg94LezeC8KiENNDSLLVqkwPGE2cBHKo/XDQXuK
	xqN6UWFy73yz7qCb0AFrJjrlwz2IYuDCpZjDXKJFhLXTlWDgrI4ZWJv94dy9RBGJRM71+1DIWK7wl
	sid5vSMyhnuvQiEe6m9czZmGst5EOhrNjbKaElx6eCaLaA6+DRHHQZ2RDnqQzTcIhMRapLws4gePm
	ZVPFajjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhrP-0000000BDya-0UnA;
	Wed, 02 Dec 2026 10:46:51 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhrM-0000000BDxU-2qCB
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:46:49 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJUQ672445
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:46:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=; b=OsgQ4lkgu3JqderD
	hvsmiT4u9e7OLNkZHrv24HsgFhFrt+mXDO5fRD3wN0tyA+0qkFjjyUo3tL7bGds2
	5nPb4fUbaMZOF+B0jbbDwizyL9V7PJM8bMGyg3yz2QIs7Pxz9KJPbBghPMUNKq4k
	JKAK/M5Z7mCtsdsPDgrPyqRIi9ISn4JEWGQHMF8ZvCUTiGgWRLdWdd+sd/3cscjs
	6rsU9q6cVHRbdsT0tRBF5jkN/+RNkpRaseqgy35/XfQ1yQZrlVezqjCjETwXCnh5
	bPO+za2HvVMdBByAxbOtwE8QrTv/uY5+Vmfeql1eC5ctY3RLqq5IZ1dZGAAMqw/v
	k5SH6g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm35p8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:46:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so2235879285a.3
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:46:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796208407; cv=none;
        d=google.com; s=arc-20260327;
        b=sEp9EgYU1h9nuJKHgu1JJmko/k02TP8rqYhAhZYQFsj/QlunfzLzzZQjuWNCO7bScq
         TbmLlm1Z2JW/vOKbneQSdzkPjCy5vmbeIGV8T86R0gQScFlbUKMOIB+pDlGIPMYjDgCd
         tG9GKLUkeF7NsiyL8YBTP6OXiNZdea7SvgCwQr+vws1ULWE8kxZIRU9u28NI81YmLFM5
         KcVry3afZmJUEZN9PKW5fbe9QjJaWAAmjGjw5U4mdShVvTz4VbneRTBD5ZKE+uQlEJpl
         NYX2aEwq7peVzaGZPZ08oXE0fPNogHfnyhmn30TMq5YGzmju1VFBtyc6A/Zy339kfx+e
         zJGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        fh=vFDA+EhWsifV/fZ01gniPyhy4xX5Kmcj89wDDcrH2TY=;
        b=rBEere3/TKR5l2T30Ic463iZZLIakJgd3/O1bs+nBJtlvedhHd3BHjTNljd6B/b+kQ
         tf3jJxfwovqoIpyx487/G7uIKRQvb3PQ5jw1HDbrO1b30toAwpCpbxioQ8KdnIP/FuAy
         GIPbnX94Cy0dQVyfPnuDvBBnaEVm0WPKdHLPgp3CyOgXIap9cVBfFZdyXQMK/3RxtYPg
         vDdm4J5cbcJ9hhQtFOVYSUri2ZNJvWI/pHqyqDLv9Kn21LVM2Vy7ELXZAz98hOQGwJ/U
         pHpz0qMN8azqy81OpDVYbHfFT0qpgzhXNbci45bn7Bw/DOAv7EfpAa/KUI4B/JxAJXjb
         ZTrA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796208407; x=1796813207; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        b=QVVmOjrpFrMAHBPGGxCsbqllz+I58myO6bpq4ENc0dSRAYEhvbGXX7cdak+Hu5wbOB
         RcGX56NJ7tigeIkYNohTCRpKyjmyz1SbOhaiTXMZe132EC4nH0o6NUZ9LcIROEI7++6R
         H8a8C4erf+90D5KeRJIQJI9yq12ZtREW1LNSRNqwKo98fpQMEDXh1IIHckuTm/XFhCA2
         diSx8GSqY03DjeW1+YAhSmXAXabLYKOmniwcUQPwoFdMHdPmCaGRr/QmBU8H5bw/66Tq
         CVues2H4oSQR5+PLgQPH3z8M1NW5bGg6NVLC6Z44tb6l6XXj+RXZiZg5LdB1QdRznq1d
         mHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208407; x=1796813207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        b=nEmWCEL42m7r5uEGyAIscqDWuXCQnll3y+jHEetsqrvzo2m8TQSTx6G2LOnlUaRShX
         6v3K6fvGSSQbdS7OhCB4JkeoGcCTpmiOUs4IsgALK/RHssHEB7r1Dwp3FMfNtLVRzNhO
         VpUPOwZIAriUI71mpFdHIXzJk9RoZsfQ1GIOgJcRtfexSVj37WPeh0Ye/TQ2IT9PqIA2
         hwyEzB9tDd6ZeSwhfnnteaR1q1JeZwvL3XcTJ2e6yUWUd6J7kCc0i9/22yX6rCAm5OyF
         YrUYHtqb5S8lRUb90SeOTpvg1Q+karTP/Mifk1kMYMy5aK+dcKfzSuTtdlUnxsnwrEkT
         nsZg==
X-Forwarded-Encrypted: i=1; AL+hErFJTywxhiI6CSplCByLVph6vbg2CUX5OIJS9VbMoJOWn2lm/5E/eY0mq9jn/2fdrqLiXjqpswQL9uY=@lists.infradead.org
X-Gm-Message-State: APuU4Z8LqAU1Y0FW4aGzirRQmHgeyWQBKT7j1N7U4ekgz7rMCr1603St
	Z5WLCNUMELfNNH2jOQiQaktVuLfX8ZwBZFCN+jKPBjO3NUOVc7xWLSBhfhX0PhNWT6kqGqwp37H
	TbCrSxPICkBg6U1MJiofjKjjxcHAjPGKAlCcxn3UjNIpt7PCbHYbqgvlm1+IOkxJDINeu8hc3ep
	6kTVkl2xbQAuLlrOmMfJW/yaPjCcQgp6Cqoq8WDyIjqV8=
X-Gm-Gg: AZFdTZdZ45XGBfn+VlVTR9Nm4HaZhdzRj9dqrckR0xHTB5ANolALkp13bRHVm9Qn9PF
	Wu1aEne4md7OgoY1qc39lnwDvev9ZJodDkbMX2bj0/j9pJ2a9YfiwYfQiw8ut2jIKsZYJnQH2Nf
	0O5buQOzrjb7AichlD4E4/W0FtxWT5zT5ogU3P9NZtcuyfttV+V484xCg4KKN5h15x0SVZvmW0B
	TMRbR0+m22GbkZFy4aYqU9HOsAfXoePInJcMhWn/yMQwTQqEnlYccjtNiCboU55fra+nzfs6Po=
X-Received: by 2002:a05:620a:6c15:b0:946:c54c:f8be with SMTP id af79cd13be357-949ba823485mr6501268185a.8.1796208406907;
        Wed, 02 Dec 2026 02:46:46 -0800 (PST)
X-Received: by 2002:a05:620a:6c15:b0:946:c54c:f8be with SMTP id
 af79cd13be357-949ba823485mr6501265285a.8.1796208406459; Wed, 02 Dec 2026
 02:46:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:46:35 +0100
X-Gm-Features: Aa3M54oBSTQQHlSecIDnOh3kMOEPDG_91iKWtSYX6TPPIm3rG_pKzQcfCoXTfvk
Message-ID: <CAFEp6-1Jfw4OKAYoYmoXe_RcMkgrA4tTdJbJU83H1BxMJu+CjA@mail.gmail.com>
Subject: Re: [PATCH v8 06/23] media: qcom: camss: Add SM8750 compatible
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX+i8/TZIdlXas
 54wvnDknAeBmqOQbF3S9HB8Yi1DuMAWO95rBQnxjhPyZpb8HgavwzDSd8u590mdTrHlKuZ3VlVk
 4r2fnbfbwUawwS9WvBL3nvNncm8i4f8=
X-Proofpoint-ORIG-GUID: rCXq05ymH-BLqdlDpe4zEhKBG6y5-BL7
X-Proofpoint-GUID: rCXq05ymH-BLqdlDpe4zEhKBG6y5-BL7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX7BhavICE8h2M
 Dle64suLc5ISahNHn39Rc634taVsRbLBgsyEcbbvDz5UnZelMq1GnG/HKXxf1l+k0LaIUSoULiX
 fKBBZSFkVtC4JOANJc1f/oxPvu7NC3TOFnzYbSZKHmCIgCGDpSBCjJnWth1zjYTqTZnOXFI1W1q
 xdfEO5t3MNcMON1ruUUpaNiukZPiCrG7qWPx+SoqGf8sCwlr23i12b2kAXcXIFT0YZqQQ+41ceN
 E0vEUi9RQ7opG7QxpaA/UQS+2aVToDqPhkoVXxdnC9FWKIwwL8o/CrMQFjkxOD3XdHWjNGFBqq9
 PhaytGm7oWndrjJ4zcIxl7Zq/CR8P2hgS4sTdX+gpPvIq9ThxACXg04EPAnG/dquTaT5J9bxA5S
 OK96/HV9DMnwn/jHNps2/1qZtwrsSqHzonA/18CjyDbD9HKMnboEQaRHS2oGjB6k6WrATGQr6qb
 3dsbEmMCczqsasjKKmQ==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0ff717 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=uNJOEc8VL5cz-77KbgoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_024648_838964_1324C642 
X-CRM114-Status: GOOD (  21.66  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgV2VubWVuZywKCk9uIFdlZCwgRGVjIDIsIDIwMjYgYXQgMTE6MDDigK9BTSBXZW5tZW5nIExp
dQo8d2VubWVuZy5saXVAb3NzLnF1YWxjb21tLmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBIYW5neGlh
bmcgTWEgPGhhbmd4aWFuZy5tYUBvc3MucXVhbGNvbW0uY29tPgo+Cj4gQWRkIHN1cHBvcnQgZm9y
IFNNODc1MCBpbiB0aGUgY2Ftc3MgZHJpdmVyLiBBZGQgaGlnaCBsZXZlbCByZXNvdXJjZQo+IGlu
Zm9ybWF0aW9uIGFsb25nIHdpdGggdGhlIGJ1cyBiYW5kd2lkdGggdm90ZXMuIE1vZHVsZSBsZXZl
bCBkZXRhaWxlZAo+IHJlc291cmNlIGluZm9ybWF0aW9uIHdpbGwgYmUgZW51bWVyYXRlZCBpbiB0
aGUgZm9sbG93aW5nIHBhdGNoZXMgb2YgdGhlCj4gc2VyaWVzLgoKV2h5IG5vdCBmdWxseSBkZXNj
cmliZSB0aGUgZGV2aWNlIGhlcmU/IEl0IGxvb2tzIGxpa2UgdGhpcyBwYXRjaAppbnRyb2R1Y2Vz
IGEgbm9uLXdvcmtpbmcgZGV2aWNlLgoKCj4KPiBSZXZpZXdlZC1ieTogQnJ5YW4gTydEb25vZ2h1
ZSA8YnJ5YW4ub2Rvbm9naHVlQGxpbmFyby5vcmc+Cj4gU2lnbmVkLW9mZi1ieTogSGFuZ3hpYW5n
IE1hIDxoYW5neGlhbmcubWFAb3NzLnF1YWxjb21tLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBXZW5t
ZW5nIExpdSA8d2VubWVuZy5saXVAb3NzLnF1YWxjb21tLmNvbT4KPiAtLS0KPiAgZHJpdmVycy9t
ZWRpYS9wbGF0Zm9ybS9xY29tL2NhbXNzL2NhbXNzLmMgfCAyMyArKysrKysrKysrKysrKysrKysr
KysrKwo+ICBkcml2ZXJzL21lZGlhL3BsYXRmb3JtL3Fjb20vY2Ftc3MvY2Ftc3MuaCB8ICAxICsK
PiAgMiBmaWxlcyBjaGFuZ2VkLCAyNCBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9tZWRpYS9wbGF0Zm9ybS9xY29tL2NhbXNzL2NhbXNzLmMgYi9kcml2ZXJzL21lZGlhL3Bs
YXRmb3JtL3Fjb20vY2Ftc3MvY2Ftc3MuYwo+IGluZGV4IDNhNWI3YzY2NWQzYTkxM2UwNjQ4OWU5
ODUzNDhiMzhhZjk3YzJmMzkuLmIwYTFmZjVlYzFmOTEzYTVhZjQ0Nzg1NTYzM2U1ZGQ0NmEzOWRl
OWMgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS9xY29tL2NhbXNzL2NhbXNz
LmMKPiArKysgYi9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3Fjb20vY2Ftc3MvY2Ftc3MuYwo+IEBA
IC00NTI5LDYgKzQ1MjksMjAgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCByZXNvdXJjZXNfaWNjIGlj
Y19yZXNfc2E4Nzc1cFtdID0gewo+ICAgICAgICAgfSwKPiAgfTsKPgo+ICtzdGF0aWMgY29uc3Qg
c3RydWN0IHJlc291cmNlc19pY2MgaWNjX3Jlc19zbTg3NTBbXSA9IHsKPiArICAgICAgIHsKPiAr
ICAgICAgICAgICAgICAgLm5hbWUgPSAiYWhiIiwKPiArICAgICAgICAgICAgICAgLmljY19id190
YmwuYXZnID0gMTUwMDAwLAo+ICsgICAgICAgICAgICAgICAuaWNjX2J3X3RibC5wZWFrID0gMzAw
MDAwLAo+ICsgICAgICAgfSwKPiArICAgICAgIC8qIEJhc2VkIG9uIDQwOTYgeCAzMDcyIDMwIEZQ
UyAyNDk2IE1icHMgbW9kZSAqLwo+ICsgICAgICAgewo+ICsgICAgICAgICAgICAgICAubmFtZSA9
ICJoZl9tbm9jIiwKPiArICAgICAgICAgICAgICAgLmljY19id190YmwuYXZnID0gNDcxODYwLAo+
ICsgICAgICAgICAgICAgICAuaWNjX2J3X3RibC5wZWFrID0gOTI1ODU3LAo+ICsgICAgICAgfSwK
PiArfTsKPiArCj4gIHN0YXRpYyBjb25zdCBzdHJ1Y3QgY2Ftc3Nfc3ViZGV2X3Jlc291cmNlcyBj
c2lwaHlfcmVzX3gxZTgwMTAwW10gPSB7Cj4gICAgICAgICAvKiBDU0lQSFkwICovCj4gICAgICAg
ICB7Cj4gQEAgLTY0MDMsNiArNjQxNywxNCBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IGNhbXNzX3Jl
c291cmNlcyBzbTg2NTBfcmVzb3VyY2VzID0gewo+ICAgICAgICAgLnZmZV9udW0gPSBBUlJBWV9T
SVpFKHZmZV9yZXNfc204NjUwKSwKPiAgfTsKPgo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IGNhbXNz
X3Jlc291cmNlcyBzbTg3NTBfcmVzb3VyY2VzID0gewo+ICsgICAgICAgLnZlcnNpb24gPSBDQU1T
U184NzUwLAo+ICsgICAgICAgLnBkX25hbWUgPSAidG9wIiwKPiArICAgICAgIC5pY2NfcmVzID0g
aWNjX3Jlc19zbTg3NTAsCj4gKyAgICAgICAuaWNjX3BhdGhfbnVtID0gQVJSQVlfU0laRShpY2Nf
cmVzX3NtODc1MCksCj4gKyAgICAgICAuY3NpcGh5X251bSA9IDYsCj4gK307Cj4gKwo+ICBzdGF0
aWMgY29uc3Qgc3RydWN0IGNhbXNzX3Jlc291cmNlcyB4MWU4MDEwMF9yZXNvdXJjZXMgPSB7Cj4g
ICAgICAgICAudmVyc2lvbiA9IENBTVNTX1gxRTgwMTAwLAo+ICAgICAgICAgLnBkX25hbWUgPSAi
dG9wIiwKPiBAQCAtNjQ1NCw2ICs2NDc2LDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9kZXZp
Y2VfaWQgY2Ftc3NfZHRfbWF0Y2hbXSA9IHsKPiAgICAgICAgIHsgLmNvbXBhdGlibGUgPSAicWNv
bSxzbTgyNTAtY2Ftc3MiLCAuZGF0YSA9ICZzbTgyNTBfcmVzb3VyY2VzIH0sCj4gICAgICAgICB7
IC5jb21wYXRpYmxlID0gInFjb20sc204NTUwLWNhbXNzIiwgLmRhdGEgPSAmc204NTUwX3Jlc291
cmNlcyB9LAo+ICAgICAgICAgeyAuY29tcGF0aWJsZSA9ICJxY29tLHNtODY1MC1jYW1zcyIsIC5k
YXRhID0gJnNtODY1MF9yZXNvdXJjZXMgfSwKPiArICAgICAgIHsgLmNvbXBhdGlibGUgPSAicWNv
bSxzbTg3NTAtY2Ftc3MiLCAuZGF0YSA9ICZzbTg3NTBfcmVzb3VyY2VzIH0sCj4gICAgICAgICB7
IC5jb21wYXRpYmxlID0gInFjb20seDFlODAxMDAtY2Ftc3MiLCAuZGF0YSA9ICZ4MWU4MDEwMF9y
ZXNvdXJjZXMgfSwKPiAgICAgICAgIHsgLmNvbXBhdGlibGUgPSAicWNvbSx4MXA0MjEwMC1jYW1z
cyIsIC5kYXRhID0gJngxcDQyMTAwX3Jlc291cmNlcyB9LAo+ICAgICAgICAgeyAuY29tcGF0aWJs
ZSA9ICJxY29tLGdseW11ci1jYW1zcyIsIC5kYXRhID0gJngxZTgwMTAwX3Jlc291cmNlcyB9LAo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3Fjb20vY2Ftc3MvY2Ftc3MuaCBi
L2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vcWNvbS9jYW1zcy9jYW1zcy5oCj4gaW5kZXggNzM0MDIz
ODM5YWJlOWVjNmE4OWIxYTVjMmEwYmQ1ZTU0NTg0NmMwZS4uMThmZjA5ODM0ZjU3MDkyZDlmYTc0
OThhYWExNmFlMTU0YWU5OWU5NCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL21lZGlhL3BsYXRmb3Jt
L3Fjb20vY2Ftc3MvY2Ftc3MuaAo+ICsrKyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vcWNvbS9j
YW1zcy9jYW1zcy5oCj4gQEAgLTk2LDYgKzk2LDcgQEAgZW51bSBjYW1zc192ZXJzaW9uIHsKPiAg
ICAgICAgIENBTVNTXzg0NSwKPiAgICAgICAgIENBTVNTXzg1NTAsCj4gICAgICAgICBDQU1TU184
NjUwLAo+ICsgICAgICAgQ0FNU1NfODc1MCwKPiAgICAgICAgIENBTVNTXzg3NzVQLAo+ICAgICAg
ICAgQ0FNU1NfS0FBTkFQQUxJLAo+ICAgICAgICAgQ0FNU1NfWDFFODAxMDAsCj4KPiAtLQo+IDIu
MzQuMQo+CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1waHkK
