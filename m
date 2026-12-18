Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A591D606A336
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i2BLXelv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIXICt7X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BvrAF8w3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PWX+ZZu+McDPCoELlxEIP5Kye7fPakrGp5ytv8VSBUc=; b=i2BLXelvRfk77TUqzhw3SruQGd
	8wfmYKe0Aa+5yw7gc5CFbsYfpPcm5osH+V68h3h0j838LHnzyomRNyEDqTdQE3eSJPTvzb7Cco3Wj
	KHX7FBtIt5wIidBIDXKKGcfePVCKK63FfTmj3EkDSDtvHYCrEAbu6ua+mhb3nZPjd9ew/sL3Rb55W
	hyYxK9paXlhN6WdrywZApnqG0zyyGLipAi2DAf+BXfYka6dTLxid1LM70bMFtP39v7QfuUe0dwR7/
	rNPMPhU9xSUrFTLr+L2JYZMS2bBlLwNuBLeY27B7E1UefBoJcs3OKLoWxFkbFZCz8TtExfq2gO0xe
	CYRIcPeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXWk-00000002TC9-0PFg;
	Fri, 18 Dec 2026 12:57:38 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXWg-00000002TBG-2S4j
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:57:37 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICS4he1633528
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:57:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bOJcpXyGUArE8tS/7XrhuVVSjQ/WZLb+aHac3ga1e7g=; b=mIXICt7XQ6FuJEco
	RbWCE3hVArovxD4RQ4C7ThEzsUw3BlRXqub1jlVRnNu0wR9zkyRFmhUDPTMN5nRk
	kZoBUybNiYC4u+aXzKlGWfwr6+iOMxNhvN/n3x92vbI3LQhDWMPl2gv3/vGfa1Ad
	2SyxPeOVLyGP3zPFcwsHSlBIKbVEoyQe4SkxjDLgIGSI3cd6WCdsTLlkigwYeeBb
	Al4rcnnxd03t20Fe38/jKqGdYnyP7Af+MX452saQu+lRzrF6pjKadBme794lpojf
	ScUMBUe5xvfKz9moUfrAOLMV+dNCXpFIDdVUIehfO1+M1ndO1YLV3LLmzfhbw0Rc
	h3au0A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r3xc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:57:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so3885791cf.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 04:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598653; x=1798203453; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bOJcpXyGUArE8tS/7XrhuVVSjQ/WZLb+aHac3ga1e7g=;
        b=BvrAF8w3tKiEvanEsjqVt0sv5E0XEWKXQfU/lCzKqopTdBjt68sMnS4GieaK216cg1
         KqzX/IgoW5pPgro5z6HUtu5yZ0SlgcgGPrjKsT8xj+f5PaGPTOHfEYa7BdKkKOOFFGmJ
         0w4VaaLwRdWcBDgXNOrLW2nBr+FRnDM39wpjtTLzqvyoBXhJPkU1jNEKrSatxnha0ElU
         SB+rNoymwO6Al9D6XOfTsLOsmsfPxsXvfQ62nI7MmqtDe2KJL2aMd3ntXreyq6scTEql
         ukEBiDPeQz80aWwHl2sBdSK7SuY5h89dCgxAmp/S5lNGsm0GcMVD75YWMeRBErS5l/jI
         Srtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598653; x=1798203453;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bOJcpXyGUArE8tS/7XrhuVVSjQ/WZLb+aHac3ga1e7g=;
        b=xCcUCQrR5N10+NOZ9H1xjM8cOvYWAAOMXJn+fiA6zXBswZOdvrQnnI1Y8ZUsYhh3R5
         NJ1Vc8AJHuLXoMQnuGE4tRF1k4q6p1o8VsjqX6rHJPG2f/nxEbb2dnziuU5db2Ma+ajP
         dKYWkZET7gTgXBst7g1Rqk6X7NCpQt53Jbg2eqs32+JdMp4465J+JJ9be6V8RbWhV+od
         GHaT8Bec+BNTVCDUMW0VKxjQ/hizuXIwL7x5I1YyjffOLbzGBpVW6T1Glna+MGdRZXvg
         X5CPdj7wZU+Cuh9tF+57e/T5/KCJOhG31oRhtukZ0YV7T7EZaT1BWuRtp3BWUX6RZM2/
         xaUA==
X-Gm-Message-State: AB4q+uF1E39gkhzXf9WHaOY2EmfYbvWDMC7R7GDPyWLOiynkUndPhd+F
	mW3pCedyVndr2z1v4ibxjMlWZY/JpEb8gmHt2XK0RianF3ShRZIJf1hab/5EbvKhLI9zuArHeL6
	uUDlUzd4au/cfgRCxEy6UJayZhGeVXRaXlEOw6/scDwSm6r+QSaBmS1n4egrTwWBLA6RV
X-Gm-Gg: AZFdTZcZoiUe1rYIR3BwE9n5c79wZF8I5mNW2R4/egf7GN48hiosjGKWSwrVllYNFdY
	EKoc7AHzshGuZpRF7i6h3ONXtqiLmK6muNuDlQ8c36DLvlXsXNzWRuwBlDOZ21Y2IyFDlBWLd05
	jUYF3fJWQLoibcySODI2LGWHm83XomTWOOtuqIoYvpfwRJO3Vb/+gEEPHlUyDxtkMeMFTCVBbLk
	1d6E+sP39CC8WAd7FHee/9B2RnlcCZKjPipbhq5Cf4G2un5xB7In/SeU6H/4hj19VInn1Fa+Nif
	fNigo723SVHqshTEq3jhKiuUPdMwVddMVW9LdBC3G70BSVcZppLH8H3SgqCsMfr8W4G/3+udQur
	ZnqyWctKwQ1LMkailViBXvbNhu0PVDozsz3MnleAl/1bQ2vh4mzRfeSYs/NPVwW1XRWkWhz4SVb
	1CFOS0gg==
X-Received: by 2002:a05:622a:8412:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-56050a20ac2mr94445581cf.5.1797598652907;
        Fri, 18 Dec 2026 04:57:32 -0800 (PST)
X-Received: by 2002:a05:622a:8412:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-56050a20ac2mr94445191cf.5.1797598652337;
        Fri, 18 Dec 2026 04:57:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm259660166b.67.2026.12.18.04.57.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:57:31 -0800 (PST)
Message-ID: <8bc835f6-92fc-40b4-beb6-26ee064125ba@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:57:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] phy: qcom: qmp-combo: Gaokun3 USB0 xHCI stops responding
 after USB3_ONLY transition
To: YoungJoon Lee <getfeus@gmail.com>, Pengyu Luo <mitltlatltl@gmail.com>,
        linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
References: <CA+m4KrAQZeEUL68dwJnVpO_ftJSS1ed86_XgnbW1g=EN=xKRcA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CA+m4KrAQZeEUL68dwJnVpO_ftJSS1ed86_XgnbW1g=EN=xKRcA@mail.gmail.com>
X-Proofpoint-ORIG-GUID: Y5eztPhsVDeT_sMMUmXx5MidBlcfdddt
X-Proofpoint-GUID: Y5eztPhsVDeT_sMMUmXx5MidBlcfdddt
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b252dbe cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=UcntCZzB9bRFh-5gN6IA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfXxZbHh8V66J5d
 kq8d359yBY+HwOK07GVNhKsWWWuV0ie+uMftsgt4/etPkakp5vrefSgzZgLuMclHOwrZoLY2cSm
 WSUWybfrEBsB3ipgBXbOB4ej20XRZ/2FIA+/RaMWVMuyZUY1J13bAaOj7YxXSZhxh17nwAsJWQk
 jBS9tGv1Htk/cmNqzFqHdvMnAH2gkTDNufOrdsvvMAjBFfHK9CwvYxa1XGlj8N6E855cSv42V1n
 X6OjDLP3O+morafjo0QtbMVQUWeOOEgLUyecLTVpzSBoqvrhztiZStFH4RfTRT18lejmJKGRN8l
 0h5CrFocfMuNGMfH1ySYrkXFS3GZB9VpGQLhpUEnQkvsdK0nTNCXkmJXoq4v7/eLDjpnKTu+gjX
 KyufdagHZaMrwbe+GqZQQRGU6J6Saz1PG8NiXKvXfnKxMRkfPvY359zyTY1jKZn2YQjVoRe1yrQ
 BxyVsSOun7CbezWwK0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX7EHaS0R9MmfU
 1fTXWU7iHP9f1lxpU639wS91V6s/n/jtZ9tScovlCGzyFEhmNKf0Xe/LfIu4NGX5yAMtKLtPpNe
 cgWRyFXkTA2XMD6R0+PtR/m8CMGWNOE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_045736_382867_5EF13BC8 
X-CRM114-Status: GOOD (  16.97  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 10:39 AM, YoungJoon Lee wrote:
> Hi,
> 
> On a Huawei MateBook E Go (Gaokun3, SC8280XP), I reproduced a USB0
> xHCI controller hang after USB 2.0 storage had registered and the
> QMP PHY switched from USB3DP to USB3_ONLY. Changing only the HS PHY
> PLL supply reference changed the outcome in a time-matched test.
> 
> Both runs used the same local 7.3.4-gaokun3-touchtest1-pllmux1 image,
> initramfs and command line. The stack is based on Linux 7.3.4 and
> the Gaokun project's 7463df37160b device sources. The port was
> a600000.usb, with QMP 88eb000.phy and HS PHY 88e5000.phy. Both DTBs
> used L9D for QMP vdda-phy and L4D for QMP vdda-pll, and declared
> mode-switch on the test QMP. The sole B/C change was vdda-pll-supply
> on the HS PHY, from L6D to L9D.
> 
> I booted with AC connected and the test device unplugged. I attached
> the same Patriot storage device (13fe:5200), Type-C adapter and USB
> 2.0 extension in the same orientation, without a DP display. First
> 480 Mbps enumeration was at 600.413 s in B and 602.532 s in C.
> Both runs logged the same QMP mode transition.
> 
> B (HS PLL on L6D):
>   601.750124  SCSI disk registered
>   602.372963  QMP switched from USB3DP to USB3_ONLY
>   640.995390  xHCI host not responding to stop endpoint command
>   640.996749  HC died; cleaning up
> 
> The controller reported HC died 39.247 s after disk registration.
> The USB device was still absent at the 114.85 s check.
> 
> C (HS PLL on L9D): no Stop Endpoint timeout or HC died in this run.
> The first connection dropped 88.300 s after disk registration with
> the cable still in place. The port started re-enumerating 0.336 s
> later. After the disk returned, it stayed attached at 480 Mbps for
> 90.092 s and completed a 32 KiB direct read. An earlier L6D run with

L9D is correct. It seems like you had your clanker obscure a simple
question of "what's the right supply" in hundreds of words that a
human had to chew through.. please limit the verbosity and get to
the point next time around. Submit the fix as a patch, please.

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
