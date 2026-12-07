Delivery-date: Mon, 07 Dec 2026 13:07:14 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXUw-007I5o-2g
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:14 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 5A9D72020F0
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:14 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2vrb4n63;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UNU4MKlk;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645234;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=UU2I2eC5C9SHsSrJNlGHVV1RlhBzT5751X7iechzSlg=;
	b=OYbfx/q7EimDgEvNuZ5HxhnUGIMw6Bx/bMgh7+wjM/+AhWdGDeM/V5eTC7/l2X76zAzp86
	UP0vjkTsXgJ4MX30zle/9mUJdCL+LHeZa8xFcpiiq6Y6mVhGM4l70JbTR7BuzTlJKdbP+T
	zj7TTq6HbPDb3t/KuI+hmb9PRY8vBun/r/nukpdi88VVX3bvOwy5F0VTIZ2MyO+w4uxAEk
	1qFZx6jQ5M5u3+Rpg6VvznJEd/sS7B4uRQhDo/nrsi/BHjc3KLEZrotEGQI7BKNbvrehpX
	f0e1Oybl6Yfhdq6tF57t8tKTm6uTCzTwd1awWf2Yiz0zBJpG5F3p457x8oc8DA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645234; a=rsa-sha256;
	cv=none;
	b=AFStZ46y1oNM8U14LLZZAzbxjVo7+W30amC3YqNaolij6QHZyh9ww95J951emTOBrwMxMS
	HoEPZYhkK9nmoUt7tlAH51xvHEuOUq9jvJJ/NyuLAYdx9ZLPffAw8PXTVz7tS3rIwYsM4N
	m22FqvyKZBmwUz321FOQGg7Qk1d2a+O+OY3Irjx9xU+jWxyImkHvlMsD3ekzZy9K5l6SXK
	ib6I3kDRwiElIqi0wqj1sHwZFjJEEYsI6t7zFQ/XSFUbzRJbGbKJsNwyYP8xud1VoKakGH
	skB5C3HVuqd18W3lEZeNAQO9rYcNoSZlE1RCaztV0xpGhdCUmfoMjpOZdfoVrA==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2vrb4n63;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UNU4MKlk;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UU2I2eC5C9SHsSrJNlGHVV1RlhBzT5751X7iechzSlg=; b=2vrb4n63Kx/OOW
	+48UNQz4lJZkO1m43oA5iHpG9nxa8LRnUqy4dX3akS/0y+hq27fRs6l0HhaVP8n2T9xIQYZ30r050
	oHMFtTm7/5ELt3luRNbopZOaELyZU823WiZkIWLp1FhomKRhlebMAxWt3MOeEYIDjUW5sygM4z5aL
	8m1zv8VVu5eDuMVRDnn5OnAGklf/q11l2ttoQOOaXngnKwwrf/phy5zFPiCPya9vB7xX2rI/Q0SKa
	cYotStfx1Je2yPmylNH/YkvboIvbsjO3sXqezZ7YyTYf9KmCC79Gza6j1EoBKuFxbeaRP7h9C5GgV
	EdDqdZf0EMPn2w7IRupQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQL-00000005V22-1xwJ;
	Mon, 07 Dec 2026 12:02:29 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQJ-00000005Uw9-0mSc
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:28 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4a9be758734so2638245f8f.1
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644945; x=1797249745; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UU2I2eC5C9SHsSrJNlGHVV1RlhBzT5751X7iechzSlg=;
        b=UNU4MKlkG5Kv3DvAaJEk2j8A/ejIIwj1WfYKRV6D9LYXO96sKkdxquQaLMlK5tfbUl
         4oMKVp1hb/KB2CB2h8EfPp7v/APVe4Q+LD7xBSVen9bxc+UOGVFGTB7zV+6rA5KlmX17
         GTJXV5UC+tIMTUtGlvDyRvDNTKUUkOZ/FvoiCbjzCqpZvWvwdp6L6fEPk8U1cuqlNi9P
         wKp7J5hyaIItL7PI0XHQcm2Nb/kKOZ/OGS/XsbvMnm8ougZoe0L7lTexh/FxfxNcREQB
         LpxTBTaemnz0VN6r80HXURTxNy7nhiYi4lFUdDXU+ZV3xq6Go503gvqmbNdy2N0x9k54
         Ahtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644945; x=1797249745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UU2I2eC5C9SHsSrJNlGHVV1RlhBzT5751X7iechzSlg=;
        b=vknfEB7No0/ot2Zwm0b+28FodtCUTVdrdh2We+JFzv0apfHl4ans7oNq0YiSNOCz3T
         BbGfoOWDyJObzl7auTf8Ka82xl6frJ5mxwhURAgO5/nKTeCjOMcHeHE3kNZvCAqdg0vR
         8PQm0U0TqejvcDIccIth1xYShY0n8IpqKZR6C5vqANMFCzlLT38I0eMgr36LEe1SVTcK
         Haps3HX46IUpWQ1yCKU79OjxpiTDOGjZC7ytN8533OGnie3oGxjh0810XjjM5EaFbkXv
         jBMakA+ij6lalMU5P2ultax+YIra8wsBifisNgH59VV98pdRDF0CbUfs421oZxIYbklf
         4y2w==
X-Gm-Message-State: AB4q+uEu1CqCyGYH4IdED9RVUmsu0XJKUykxxLq4jqsMPqTtFTU9wrLe
	MlIMNblss8jVNc+ZmrSaYKm9ma3gn8+nwtNAk5813OAVOB5nvY1oGLbXcU5itotw
X-Gm-Gg: AZFdTZdMaFmI1j14GFnFcHfy54UIVM6vWLFK2AUMfdMym0QKE6oI+rE0gTw8fVx8cgt
	Vr3UEQ6CNtuC07HcPU9MQgvVUf1IPk+bI7qScr6R9CrAECYcUqm+pp+2BOAPYDPvqs7K/pNgZd4
	sILHfWu2/mMMbHuku6s4Q4NyodoGdXb55aYhIbsuQI+T92S4mnBa4rRMVuQ/a+0tK9AHAZxuexh
	iG+jdCeEYn06FD3pt1P0mInJnhCfiVlD2os085tdw12DL7HNB68UpZWl8BGbXSCLef5ke58AoiE
	VWcuRJRTIT6Ysn00MLiYx5CwKjLs6P5pBL0QNc+kNXEasYcz78/drbIpmEd/BTLlRgS2Ybp5cdw
	AUKRGrUhN7+VRzNDoZhOTtxdULWMukn6gbUwB01aBZYIzltCukSTpJCA6sLItJoOuH9DJqrsRnM
	PHt6lZHuIP9qFO9ktY4MgMyfPh/Lj64OEkEhKp9uG1LRnHJlazRSldoFf9Ax7h6GbwcF0a2tbmH
	bsYtGi4a6h96CXPIrFjAKLZB4tC1e3XPDf+V1lyrudnacWBba6XNNMp12FAn9XhkcZ3DCEbOS8q
	jAjVzWXR+v/g8cgfpq9XusUmUlndkq7hGw==
X-Received: by 2002:a05:6000:490b:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4d1ea1d6087mr21812739f8f.36.1796644945512;
        Mon, 07 Dec 2026 04:02:25 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:24 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 12/30] scripts/dtc: fix discarded const qualifiers in fdt_overlay.c
Date: Mon,  7 Dec 2026 15:01:47 +0300
Message-ID: <20261207120205.1383217-13-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040227_234072_B80AE3E4 
X-CRM114-Status: UNSURE (   8.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  memchr() returns a const-qualified pointer for const input,
    so assigning its result to char * discards the const qualifier. GCC 16 rejects
    this with -Werror=discarded-qualifiers and scripts/dtc no lon [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:432 listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::432:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 5A9D72020F0
X-Rspamd-Server: mx1
X-Stat-Signature: 3h6rckqn4c94mffa3g1frhmshtz745wu

memchr() returns a const-qualified pointer for const input, so assigning
its result to char * discards the const qualifier.  GCC 16 rejects this
with -Werror=discarded-qualifiers and scripts/dtc no longer builds.

Make sep const like the upstream libfdt does; endptr stays char * because
strtoul() expects a char **.

Ported from dtc commit 9a1c801a1a3c ("Fix discarded const qualifiers").

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 scripts/dtc/libfdt/fdt_overlay.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/scripts/dtc/libfdt/fdt_overlay.c b/scripts/dtc/libfdt/fdt_overlay.c
index 5c0c3981b8..75b0619942 100644
--- a/scripts/dtc/libfdt/fdt_overlay.c
+++ b/scripts/dtc/libfdt/fdt_overlay.c
@@ -431,7 +431,8 @@ static int overlay_fixup_phandle(void *fdt, void *fdto, int symbols_off,
 		const char *fixup_str = value;
 		uint32_t path_len, name_len;
 		uint32_t fixup_len;
-		char *sep, *endptr;
+		const char *sep;
+		char *endptr;
 		int poffset, ret;
 
 		fixup_end = memchr(value, '\0', len);
-- 
2.54.0



