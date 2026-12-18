Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3C2606A331
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 10:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y1nirQEN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Th2WlJA2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/wZXadtVkRj168GgGDSzsbimCIChmdFXfFXnFc947/s=; b=Y1nirQENnepOD/boZr9UDHlKUl
	Omz//5j1oPrGIQJkpCm9Bcv2jkqxwnKbkBbDxHcBUu/2Dbc2RBUBugPzmqsAVZva5D7/2vMPwbPyk
	1u1e60drKP6PS2FmuDSx+uQseJcsVfs1uJMzF3jqUUf09Tk7l22Fr3syaUz4ZOxmFcOJJ/qxlaAdH
	8DTwdeSgEQHO8W5gwuU1/MqnO7Jg47Hl2dAmLkrlvQkTCzsm1399hCik0HYkRs/eVqLKR8GCnuHOR
	90aEVBrdSjvhr+WzzGp5X+UUKzMeKI8PDSXl/0trM40nVyFCm84V2SajZ0ihPer8pxd5cnXqyzjaD
	UnzLXpmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUwP-00000001zYa-0uXa;
	Fri, 18 Dec 2026 10:11:57 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUwF-00000001zSe-2LIf
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 10:11:54 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so2425223a12.3
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 02:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588705; x=1798193505; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=Th2WlJA2B8Ydw0/DUq3jfupBKj/vO8nuREbpgPfQ+wPvAUuvqOdYfIcu6upKGInno0
         zWNO2eH5LsSPZudPAbT5D/+AaaHpoGIm7QysXjoFcWHJ8qkB1fMFSXJ8J0pr3/V7ci0z
         TEkhJe52IRJjYe5v4rKCGVy0r/S43Yy1kaieAREcM6IC4/DsDkqGdU5YD06Ek7kl1bHL
         fHtlwqmtkdgBW3zm5WRT+xP+aq5SWPvIen2YTkSZGmJ6nShzG1Qp+A5rZw0S336tLySi
         oOC2EBiE6THfwL28t4xA9J7/WZaMIjZbUuXGN6g+mBE16NjV3mURO4caUtFiAiEybhPv
         8+GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588705; x=1798193505;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=B1jLOU1WjwPIzqKImOPcV/NIncCG/zFxDBR3TpkMkpG1D9MAuY3YbjqDI1pTb77tzb
         8xOa+SIhoTux53KIzgL2vvBbzxdxRJNQetDmJWgw/HwFtXKfTctmgERWZqdQ81W8BtP5
         A49vpTStKjtI69uZevGejsbzMI2YDxn9UIRqTiWReoKGRwopocm9+jspbt93ZKgAAXRx
         67WeW2z5YqZStuth6Mznk7LRYy9e1RV4i8VbEODjE2734CdHd+O3n5/4sfn+1nZxSPL/
         AbCg5Q70L9I20PrgXbEosWNqsnSbEQFLm55jlCTu8pCNzU3xEx/4ACl1RtdP6B51PYpP
         UVpw==
X-Forwarded-Encrypted: i=1; AL+hErHbORPFpPp+rbtFA33QDbKjL8Ug5/iETe/YX7sLX36bXFoxF5ZN7/W7RMOivveoQ3zNdkdTGkcGh3c=@lists.infradead.org
X-Gm-Message-State: AB4q+uGZz2HBjbk5J3Bv2sCDjfqjZLiNCx8KGLoRLmibdlFamiXF6OPS
	WreqnXGUzaeAQkcmL91jT9KJUApIMp8V+znsZPqBs8nJFjnMRHJnpqy5g2brAqp0PVI=
X-Gm-Gg: AZFdTZd0XrUMWny/FD8gfZE8bIiLFF1LCzGlSPY9znKv596613gkABVyEeBjPwXf2ax
	yIjxgHqH5IFqqhZSNLocD4Vw5bU1t8TyzCgulMIXnEuLK6L4hBM9X9jjEcawL4qqX+Uz85qvCcP
	XtOaZ/huiLP9UJ6H+sqpvuLVC9nnshRtFJKKmQ63DJl3OaEtUmzsDk/ot1RTujoWKnIsA1wAUqx
	rUo2l0zLoT9SbbqsHEUhOYT52lSUDEsZhg9s1x+BdCgmBCc4wkZJcN5Uo5z/oPFOQTG+eyjoIg/
	YIoLDA1fLmlHjJY6ObMIDqOhbKxZ4huGUdqfMbNJlQL5GDpM43LhDE16V+5/UiviEDn96nPWqno
	MIHl68VyIhMmxb1sEIjux+HUOjmhbPm8DZfmfidPnpYe17FUvS8wHAh5QT/8LYHNomZLY2D6HSY
	UJQ41I6Pc+Fz5kKsTK5nSOzu6novZsAmfLgcD1aILDRJvP2umSsmAI9JDgG+xiANmMz0Wo4ts03
	g1FSU58a3U67xGpI57RqKIiqstMozYAKeedf6ZL7WR5PevYNAajtVPniqYQA49iW9MvugwYXACL
	2etgbcXzugA7omwWzk3BLNU5Lkny93Jp5Zlr3uEyavGhuRw6/LwVL/LB+PtlxRhowfO7ZhofKsK
	3xEg4D2WO/sDzA6owQch1uSXM3AUdGXtW/eU2sJY=
X-Received: by 2002:a05:6402:c4c8:20b0:6b8:7803:30ad with SMTP id 4fb4d7f45d1cf-6cb35d3f3efmr2072459a12.16.1797588705220;
        Fri, 18 Dec 2026 02:11:45 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:44 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH RESEND v2 0/3] phy: samsung-ufs: fix gs101 OOB read and use
 counted config tables
Date: Fri, 18 Dec 2026 10:11:37 +0000
Message-Id: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021147_621622_CFAA2F03 
X-CRM114-Status: UNSURE (   7.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpCb290aW5nIGEgZ3MxMDEgcGxhdGZvcm0gd2l0aCBnZW5lcmljIEtBU0FOIGVuYWJsZWQg
dHJpZ2dlcnMgYQpnbG9iYWwtb3V0LW9mLWJvdW5kcyByZWFkIGR1cmluZyBVRlMgUEhZIGNhbGli
cmF0aW9uIGJlY2F1c2UKdGVuc29yX2dzMTAxX3ByZV9wd3JfaHNfY29uZmlnW10gb21pdHMgdGhl
IEVORF9VRlNfUEhZX0NGRyBzZW50aW5lbC4KClRoaXMgc2VyaWVzIHN0YXJ0cyB3aXRoIHRoZSBt
aW5pbWFsIGZpeCBzdWl0YWJsZSBmb3IgYmFja3BvcnRpbmcgdG8Kc3RhYmxlIGtlcm5lbHMsIGZv
bGxvd2VkIGJ5IHR3byBoYXJkZW5pbmcgcGF0Y2hlcyB0byBwcmV2ZW50IG1pc3NpbmcKc2VudGlu
ZWxzIGFuZCBvdXQtb2YtYm91bmRzIGNvbmZpZyB0YWJsZSBhY2Nlc3NlcyBpbiB0aGUgZnV0dXJl
OgoKLSBGaXggdGhlIGdsb2JhbC1vdXQtb2YtYm91bmRzIHJlYWQgb24gZ3MxMDEgYnkgYWRkaW5n
IHRoZSBtaXNzaW5nCiAgRU5EX1VGU19QSFlfQ0ZHIHRlcm1pbmF0b3IgKHRhZ2dlZCBmb3Igc3Rh
YmxlKS4KLSBFbWJlZCB0aGUgcGVyLVNvQyBjb25maWcgcG9pbnRlciBhcnJheXMgaW4gc3RydWN0
CiAgc2Ftc3VuZ191ZnNfcGh5X2RydmRhdGEgd2l0aCBmaXhlZCBib3VuZHMgYW5kIG1vdmUgdGhl
bSB0byAucm9kYXRhLgotIFJlcGxhY2UgRU5EX1VGU19QSFlfQ0ZHIHNlbnRpbmVsIGl0ZXJhdGlv
biB3aXRoIEFSUkFZX1NJWkUoKS1jb3VudGVkCiAgdGFibGVzIGFubm90YXRlZCB3aXRoIF9fY291
bnRlZF9ieV9wdHIoKS4KCk9uIGFybTY0IChub24tZGVidWcgYnVpbGQpLCB0aGUgdHdvIHJlZmFj
dG9yIHBhdGNoZXMgc2hyaW5rCnBoeS1leHlub3MtdWZzLm8gYnkgMTQ0IGJ5dGVzIG92ZXJhbGwg
KC50ZXh0IC0xNjAsIC5kYXRhIC0xNzYsCi5yb2RhdGEgKzE5MikuCgpOb3RlIHRoYXQgZXh5bm9z
YXV0b3Y5X3Vmc19waHkud2FpdF9mb3JfY2RyIGlzIG5ldmVyIGNhbGxlZCAoYmVmb3JlIG9yCmFm
dGVyIHRoaXMgc2VyaWVzKSwgYmVjYXVzZSBleHlub3NhdXRvdjkgZGVmaW5lcyBuZWl0aGVyIGEK
Q0ZHX1BPU1RfUFdSX0hTIHRhYmxlIG5vciBoaWJlcm44IHRhYmxlcyAtIHRoaXMgc2VyaWVzIHBy
ZXNlcnZlcyB0aGUKZXhpc3Rpbmcgd2FpdF9mb3JfY2RyIGJlaGF2aW91ci4KClRlc3RlZCBvbiBQ
aXhlbCA2IChnczEwMSkgd2l0aCBnZW5lcmljIEtBU0FOIGFuZCBVQlNBTl9CT1VORFMgZW5hYmxl
ZCwKaW5jbHVkaW5nIFVGUyBoaWJlcm44IGVudGVyL2V4aXQgY3ljbGVzLgoKQ2hlZXJzCkFuZHJl
JwoKU2lnbmVkLW9mZi1ieTogQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9y
Zz4KLS0tCkNoYW5nZXMgaW4gdjI6Ci0gY29tbWl0IG1lc3NhZ2UgdHlwbyBpbiBwYXRjaCAzLzMK
LSByZWJhc2Ugb250byBuZXh0LTIwMjYxMjA4Ci0gY29sbGVjdCB0YWdzCi0gTGluayB0byB2MTog
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTEyNy1nczEwMS11ZnMtcGh5LW9vYi12MS0w
LTE0NGIwZTA0YzNhOEBsaW5hcm8ub3JnCgotLS0KQW5kcsOpIERyYXN6aWsgKDMpOgogICAgICBw
aHk6IHNhbXN1bmc6IGdzMTAxLXVmczogdGVybWluYXRlIHByZV9wd3JfaHMgY29uZmlnCiAgICAg
IHBoeTogc2Ftc3VuZy11ZnM6IGVtYmVkIGNmZ3MgYXJyYXlzIGluIGRydmRhdGEKICAgICAgcGh5
OiBzYW1zdW5nLXVmczogdXNlIGNvdW50ZWQgY29uZmlnIHRhYmxlcwoKIGRyaXZlcnMvcGh5L3Nh
bXN1bmcvcGh5LWV4eW5vczctdWZzLmMgICAgICAgIHwgMTcgKysrKy0tLS0tLQogZHJpdmVycy9w
aHkvc2Ftc3VuZy9waHktZXh5bm9zYXV0b3Y5LXVmcy5jICAgfCAxNCArKystLS0tLQogZHJpdmVy
cy9waHkvc2Ftc3VuZy9waHktZXh5bm9zYXV0b3Y5MjAtdWZzLmMgfCAyNSArKysrKysrLS0tLS0t
LS0KIGRyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LWZzZC11ZnMuYyAgICAgICAgICAgIHwgMjMgKysr
KysrLS0tLS0tLQogZHJpdmVycy9waHkvc2Ftc3VuZy9waHktZ3MxMDEtdWZzLmMgICAgICAgICAg
fCAyNiArKysrKystLS0tLS0tLS0KIGRyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LXNhbXN1bmctdWZz
LmMgICAgICAgIHwgNDggKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLQogZHJpdmVycy9waHkv
c2Ftc3VuZy9waHktc2Ftc3VuZy11ZnMuaCAgICAgICAgfCAyNiArKysrKysrKysrKystLS0KIDcg
ZmlsZXMgY2hhbmdlZCwgODcgaW5zZXJ0aW9ucygrKSwgOTIgZGVsZXRpb25zKC0pCi0tLQpiYXNl
LWNvbW1pdDogOTUwNjk1OWJkOGIzMTkyNmUyOWRlOTRlYjRlZGFkZjRmZjJiMTY1MwpjaGFuZ2Ut
aWQ6IDIwMjYxMTI1LWdzMTAxLXVmcy1waHktb29iLTgwMzAzYTY1MWY0YgoKQmVzdCByZWdhcmRz
LAotLSAKQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9yZz4KCgotLSAKbGlu
dXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
